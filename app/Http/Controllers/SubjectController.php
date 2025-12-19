<?php

namespace App\Http\Controllers;
use App\Http\Requests\SubjectRequest;
use App\Models\Subject;
use Illuminate\Http\Request;    

class SubjectController extends Controller
{
   
    /**
     * Display a listing of the subjects.
     *
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function index(Request $request)
    {
        //pagination
        $query = Subject::query();
        if ($request->filled('year')) {
            $query->where('year', $request->input('year'));
        } else {
            $query->where('year', date('Y'));
        }

        if ($request->filled('search')) {
            $query->where('name', 'like', '%' . $request->input('search') . '%');
        }
        if ($request->filled('type')) {
            $query->where('type', $request->input('type'));
        }

        $subjects = $query->get();
        return $this->sendResponse($subjects, 'Subjects retrieved successfully.');
    }
    /**
     * Display the specified subject.
     *
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function show($id)
    {
        $subject = Subject::findOrFail($id);
        return $this->sendResponse($subject, 'Subject retrieved successfully.');
    }
    
    /**
     * Store a newly created subject in storage.
     *
     * @param SubjectRequest $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function store(SubjectRequest $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            $data = $request->validated();
            $subject = Subject::create($data);
            return $this->sendResponse($subject, 'Subject created successfully.');
        }, 'Subject creation failed');
    }
    
    /**
     * Update the specified subject in storage.
     *
     * @param SubjectRequest $request
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function update(SubjectRequest $request, $id)
    {
        return $this->handleWithTryCatch(function () use ($request, $id) {
            $data = $request->validated();
            $subject = Subject::findOrFail($id);
            $subject->update($data);
            return $this->sendResponse($subject, 'Subject updated successfully.');
        }, 'Subject update failed');
    }

    /**
     * Remove the specified subject from storage.
     *
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function destroy($id)
    {
        return $this->handleWithTryCatch(function () use ($id) {
            $subject = Subject::findOrFail($id);
            $subject->delete();
            return $this->sendResponse([], 'Subject deleted successfully.');
        }, 'Subject deletion failed');
    }
}







