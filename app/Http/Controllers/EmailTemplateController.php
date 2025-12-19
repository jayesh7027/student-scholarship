<?php

namespace App\Http\Controllers;
use App\Http\Requests\EmailTemplateRequest;
use App\Models\EmailTemplate;
use Illuminate\Http\Request;    

class EmailTemplateController extends Controller
{
    /**
     * Display a listing of the email templates.
     *
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function index(Request $request)
    {
        $query = EmailTemplate::query();

        if ($request->filled('year')) {
            $query->where('year', $request->input('year'));
        } else {
            $query->where('year', date('Y'));
        }

        if ($request->filled('search')) {
            $query->where(function ($q) use ($request) {
                $q->where('slug', 'like', '%' . $request->input('search') . '%')
                  ->orWhere('subject', 'like', '%' . $request->input('search') . '%');
            });
        }
        $emailTemplates = $query->get();
        return $this->sendResponse($emailTemplates, 'Email Templates retrieved successfully.');
    }
    /**
     * Display the specified email template.
     *
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */    
    public function show($id)
    {
        $emailTemplate = EmailTemplate::findOrFail($id);
        return $this->sendResponse($emailTemplate, 'Email Template retrieved successfully.');
    }  
    /**
     * Store a newly created email template in storage.
     *
     * @param EmailTemplateRequest $request
     * @return \Illuminate\Http\JsonResponse
     */  
    public function store(EmailTemplateRequest $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            $data = $request->validated();
            $emailTemplate = EmailTemplate::create($data);
            return $this->sendResponse($emailTemplate, 'Email Template created successfully.');
        }, 'Email Template creation failed');
    }
    /**
     * Update the specified email template in storage.
     *
     * @param EmailTemplateRequest $request
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */    
    public function update(EmailTemplateRequest $request, $id)
    {
        return $this->handleWithTryCatch(function () use ($request, $id) {
            $data = $request->validated();
            $emailTemplate = EmailTemplate::findOrFail($id);
            $emailTemplate->update($data);
            return $this->sendResponse($emailTemplate, 'Email Template updated successfully.');
        }, 'Email Template update failed');
    }
    /**
     * Remove the specified email template from storage.
     *
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function destroy($id)
    {
        return $this->handleWithTryCatch(function () use ($id) {
            $emailTemplate = EmailTemplate::findOrFail($id);
            $emailTemplate->delete();
            return $this->sendResponse([], 'Email Template deleted successfully.');
        }, 'Email Template deletion failed');
    }
}







