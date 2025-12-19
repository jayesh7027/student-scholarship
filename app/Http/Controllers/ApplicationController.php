<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Application;
use App\Models\ApplicationEducation;
use App\Models\ApplicationEducationDetail;
use App\Models\ApplicationReference;
use App\Models\ApplicationWorkExperiance;
use Illuminate\Support\Facades\DB;
use App\Models\ApplicationButton;
use App\Models\ApplicationComment;


class ApplicationController extends Controller
{
    
   
    /**
     * Display a listing of countries.
     *
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function index(Request $request)
    {
        // If filtering for subject, join with subjects table, else just select applications
        // Only join subjects for applications where subject is not null or empty
        $selectFields = [
            'applications.id',
            'applications.first_name',
            'applications.last_name',
            'applications.email',
            'applications.mobile_no',
            'applications.institution_name',
            'applications.degree',
            'applications.other_degree',
            'applications.course_duration_months',
            'applications.subject',
            'subjects.name as subject_name',
            'education_details.ug_degree',
            'education_details.ug_final_year',
            'education_details.ug_university'
        ];

        $query = Application::select($selectFields)
            ->leftJoin('subjects', 'applications.subject', '=', 'subjects.id')
            ->leftJoin('application_education', 'applications.id', '=', 'application_education.application_id')
            ->leftJoin(DB::raw('(
                SELECT ed.* FROM application_education_details ed
                INNER JOIN (
                    SELECT MIN(id) as min_id, education_id
                    FROM application_education_details
                    GROUP BY education_id
                ) as min_edu ON ed.id = min_edu.min_id
            ) as education_details'), 'application_education.id', '=', 'education_details.education_id');

        if ($request->filled('status')) {
            $query->where('applications.application_status_id', $request->input('status'));
        }
        if ($request->filled('year')) {
            $query->where('applications.year', $request->input('year'));
        } else {
            $query->where('applications.year', date('Y'));
        }

        // Search across all selected fields
        if ($request->filled('search')) {
            $search = $request->input('search');
            $query->where(function($q) use ($selectFields, $search) {
                foreach ($selectFields as $field) {
                    // Remove alias for searching
                    $searchField = explode(' as ', $field)[0];
                    $q->orWhere($searchField, 'like', "%$search%");
                }
            });
        }

        $applications = $query->get();

        return $this->sendResponse($applications, 'Applications retrieved successfully.');
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function store(Request $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            if(isset($request['applications'])){
                $applicationData = $request['applications'];

                // Handle file uploads for identity_proof, resume, and photo
                $fileFields = ['identity_proof', 'resume', 'photo','offer_letter','fee_statement','grant_proof','other_sources_fund_proof','toefl_upload','ielts_upload','gre_upload'];
                foreach($fileFields as $fileField) {
                    if ($request->hasFile('applications.' . $fileField)) {
                        $file = $request->file('applications.' . $fileField);
                        $originalName = pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME);
                        $extension = $file->getClientOriginalExtension();
                        $filename = $originalName . '_' . time() . '.' . $extension;
                        $path = $file->storeAs($fileField . 's', $filename, 'public');
                        $applicationData[$fileField] = $path;
                    } else {
                        // If not set or empty, ensure key exists and is null
                        if (!isset($applicationData[$fileField]) || empty($applicationData[$fileField])) {
                            $applicationData[$fileField] = null;
                        }
                    }
                }
                $applicationData['application_status_id'] = 4;
                $application = Application::create($applicationData);

                // Handle education entries
                if (isset($request['application_education']) && is_array($request['application_education'])) {
                    $educationData = $request['application_education'];
                    $educationData['application_id'] = $application->id;

                    $educationFileFields = ['sub_portfolio_doc','sub_writing_sample','sub_portfolio_writing_sample','ug_academic_award','ug_extracurricul_atta'];
                    foreach ($educationFileFields as $fileField) {
                        if ($request->hasFile('application_education.' . $fileField)) {
                            $file = $request->file('application_education.' . $fileField);
                            $originalName = pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME);
                            $extension = $file->getClientOriginalExtension();
                            $filename = $originalName . '_' . time() . '.' . $extension;
                            $path = $file->storeAs($fileField . 's', $filename, 'public');
                            $educationData[$fileField] = $path;
                        } else {
                            // If not set or empty, ensure key exists and is null
                            if (!isset($educationData[$fileField]) || empty($educationData[$fileField])) {
                                $educationData[$fileField] = null;
                            }
                        }
                    }
                    $education = ApplicationEducation::create($educationData);

                    //Handle multiple education details entries
                    if (isset($request['application_education_details']) && is_array($request['application_education_details'])) {
                        $educationDetailFileFields = ['ug_final_year_marksheet','ug_marksheet_first','ug_marksheet_sec','ug_marksheet_third','ug_marksheet_fourth','ug_marksheet_fifth'];

                        foreach ($request['application_education_details'] as $i => $educationDetail) {
                            foreach ($educationDetailFileFields as $fileField) {
                                $inputKey = "application_education_details.$i.$fileField";
                                if ($request->hasFile($inputKey)) {
                                    $file = $request->file($inputKey);
                                    $originalName = pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME);
                                    $extension = $file->getClientOriginalExtension();
                                    $filename = $originalName . '_' . time() . '.' . $extension;
                                    $path = $file->storeAs($fileField . 's', $filename, 'public');
                                    $educationDetail[$fileField] = $path;
                                } else {
                                    if (!isset($educationDetail[$fileField]) || empty($educationDetail[$fileField])) {
                                        $educationDetail[$fileField] = null;
                                    }
                                }
                            }
                            ApplicationEducationDetail::create(array_merge($educationDetail, ['education_id' => $education->id]));
                        }
                    }
                }

                // Handle multiple references
                if (isset($request['application_references']) && is_array($request['application_references'])) {
                    foreach ($request['application_references'] as $reference) {
                        ApplicationReference::create(array_merge($reference, ['application_id' => $application->id]));
                    }
                }

                // Handle multiple work experiences
                if(isset($request['application_work_experiences'])){
                    ApplicationWorkExperiance::create(array_merge($request['application_work_experiences'], ['application_id' => $application->id]));
                }
            }
            return $this->sendResponse($application, 'Application submitted successfully.');
        }, 'Application submission failed');
    }

    /**
     * Display the specified resource.
     *
     * @param string $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function show($id)
    {
        $application = Application::with([
            'education.educationDetails',
            'references',
            'work_experiences'
        ])->findOrFail($id);
        return $this->sendResponse($application, 'Application retrieved successfully.');
    }

    /**
     * Update the specified application and its related data.
     *
     * @param Request $request
     * @param string $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function update(Request $request, $id)
    {
        return $this->handleWithTryCatch(function () use ($request, $id) {
            $application = Application::findOrFail($id);
            if(isset($request['applications'])){
                $applicationData = $request['applications'];

                // Handle file uploads for identity_proof, resume, and photo
                $fileFields = ['identity_proof', 'resume', 'photo','offer_letter','fee_statement','grant_proof','other_sources_fund_proof','toefl_upload','ielts_upload','gre_upload'];
                foreach($fileFields as $fileField) {
                    if ($request->hasFile('applications.' . $fileField)) {
                        $file = $request->file('applications.' . $fileField);
                        $originalName = pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME);
                        $extension = $file->getClientOriginalExtension();
                        $filename = $originalName . '_' . time() . '.' . $extension;
                        $path = $file->storeAs($fileField . 's', $filename, 'public');
                        $applicationData[$fileField] = $path;
                    }
                }
                $application->update($applicationData);

                // Handle education entries
                if (isset($request['application_education']) && is_array($request['application_education'])) {
                    $educationData = $request['application_education'];
                    $educationData['application_id'] = $application->id;

                    $educationFileFields = ['sub_portfolio_doc','sub_writing_sample','sub_portfolio_writing_sample','ug_academic_award','ug_extracurricul_atta'];
                    foreach ($educationFileFields as $fileField) {
                        if ($request->hasFile('application_education.' . $fileField)) {
                            $file = $request->file('application_education.' . $fileField);
                            $originalName = pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME);
                            $extension = $file->getClientOriginalExtension();
                            $filename = $originalName . '_' . time() . '.' . $extension;
                            $path = $file->storeAs($fileField . 's', $filename, 'public');
                            $educationData[$fileField] = $path;
                        }
                    }
                    // Update or create education
                    $education = ApplicationEducation::updateOrCreate(
                        ['application_id' => $application->id],
                        $educationData
                    );

                    // Handle multiple education details entries
                    if (isset($request['application_education_details']) && is_array($request['application_education_details'])) {
                        $educationDetailFileFields = ['ug_final_year_marksheet','ug_marksheet_first','ug_marksheet_sec','ug_marksheet_third','ug_marksheet_fourth','ug_marksheet_fifth'];

                        foreach ($request['application_education_details'] as $i => $educationDetail) {
                            foreach ($educationDetailFileFields as $fileField) {
                                $inputKey = "application_education_details.$i.$fileField";
                                if ($request->hasFile($inputKey)) {
                                    $file = $request->file($inputKey);
                                    $originalName = pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME);
                                    $extension = $file->getClientOriginalExtension();
                                    $filename = $originalName . '_' . time() . '.' . $extension;
                                    $path = $file->storeAs($fileField . 's', $filename, 'public');
                                    $educationDetail[$fileField] = $path;
                                }
                            }
                            // Update or create education detail
                            ApplicationEducationDetail::updateOrCreate(
                                [
                                    'education_id' => $education->id,
                                    'id' => $educationDetail['id'] ?? null
                                ],
                                array_merge($educationDetail, ['education_id' => $education->id])
                            );
                        }
                    }
                }

                // Handle multiple references
                if (isset($request['application_references']) && is_array($request['application_references'])) {
                    foreach ($request['application_references'] as $reference) {
                        ApplicationReference::updateOrCreate(
                            [
                                'application_id' => $application->id,
                                'id' => $reference['id'] ?? null
                            ],
                            array_merge($reference, ['application_id' => $application->id])
                        );
                    }
                }

                // Handle multiple work experiences
                if(isset($request['application_work_experiences'])){
                    ApplicationWorkExperiance::updateOrCreate(
                        [
                            'application_id' => $application->id,
                            'id' => $request['application_work_experiences']['id'] ?? null
                        ],
                        array_merge($request['application_work_experiences'], ['application_id' => $application->id])
                    );
                }
            }
            return $this->sendResponse($application, 'Application updated successfully.');
        }, 'Application update failed');
    }

    /**
     * List application status with count and status name
     */
    public function status()
    {
        $statusSummary = DB::table('application_statuses as s')
            ->leftJoin('applications as a', 's.id', '=', 'a.application_status_id')
            ->select('s.id', 's.status_name', 's.category', DB::raw('COUNT(a.id) as application_count'))
            ->groupBy('s.category', 's.id', 's.status_name')
            ->orderBy('s.category')
            ->get();

        return $this->sendResponse($statusSummary, 'Application status list grouped by category.');
    }

    /**
     * This function is for the dashboard stats count of the role wise users with role name from roles table, dispaly all roles even if user count is 0
     * @return \Illuminate\Http\JsonResponse
     */
    public function roleWiseUserStats()
    {
        $roleWiseStats = DB::table('roles')
            ->leftJoin('users', 'roles.id', '=', 'users.role_id')
            ->select('roles.name as role_name', DB::raw('COUNT(users.id) as user_count'))
            ->groupBy('roles.name')
            ->get();

        return $this->sendResponse($roleWiseStats, 'Role wise user stats retrieved successfully.');
    }

    /**
     * This action to get comments list based on application id
     * @param string $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function commentList($id)
    {
        $comments = ApplicationComment::with('user:id,first_name,last_name')
            ->where('application_id', $id)
            ->orderBy('created_at', 'ASC')
            ->get();

        return $this->sendResponse($comments, 'Comments retrieved successfully.');
    }

    /**
     * THis action save application comments
     * @param Request $request
     * @param string $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function saveComment(Request $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            $data = $request->validate([
                'comment' => 'required|string',
                'application_id' => 'required|exists:applications,id',
                'year' => 'nullable',
            ]);
            $data['user_id'] = auth()->user()->id;
            $comment = ApplicationComment::create($data);
            return $this->sendResponse($comment, 'Comment added successfully.');
        }, 'Comment save failed');
    }
    /**
     * This action to get single comment based on comment id
     * @param string $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function getComment($id)
    {
        $comment = ApplicationComment::findOrFail($id);
        return $this->sendResponse($comment, 'Comment retrieved successfully.');
    }

    /**
     * THis action edit application comments
     * @param Request $request
     * @param string $id
     * @return \Illuminate\Http\JsonResponse    
     */
    public function updateComment(Request $request, $id)
    {
        return $this->handleWithTryCatch(function () use ($request, $id) {
            $data = $request->validate([
                'comment' => 'required|string'
            ]);
            $comment = ApplicationComment::findOrFail($id);
            $comment->update($data);
            return $this->sendResponse($comment, 'Comment updated successfully.');
        }, 'Comment update failed');
    }

    /**
     * THis action delete application comments
     * @param string $id
     * @return \Illuminate\Http\JsonResponse    
     */
    public function deleteComment($id)
    {
        return $this->handleWithTryCatch(function () use ($id) {
            $comment = ApplicationComment::findOrFail($id);
            $comment->delete();
            return $this->sendResponse([], 'Comment deleted successfully.');
        }, 'Comment delete failed');
    }

    /**
     * This action get application buttons status true with order by sort_order
     * @return \Illuminate\Http\JsonResponse
     */
    public function getApplicationButtons()
    {
        $buttons = ApplicationButton::where('status', true)
            ->orderBy('sort_order')
            ->get();

        return $this->sendResponse($buttons, 'Application buttons retrieved successfully.');
    }
    
    /**
     * This action for the notification flag toggle
     * @return \Illuminate\Http\JsonResponse
     */
    public function toggleNotificationFlag($id)
    {
        return $this->handleWithTryCatch(function () use ($id) {
            $application = Application::findOrFail($id);
            $application->notification_flag = !$application->notification_flag;
            $application->save();

            return $this->sendResponse($application, 'Notification flag changed successfully.');
        }, 'Notification flag change failed');
    }


}