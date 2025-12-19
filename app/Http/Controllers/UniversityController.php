<?php

namespace App\Http\Controllers;
use App\Http\Requests\UniversityRequest;
use App\Models\University;
use Illuminate\Http\Request;    

class UniversityController extends Controller
{
    /**
     * Display a listing of the universities.
     *
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function index(Request $request)
    {
        
        $query = University::with('country:id,name');

        if ($request->filled('year')) {
            $query->where('year', $request->input('year'));
        } else {
            $query->where('year', date('Y'));
        }

        if ($request->filled('search')) {
            $query->where(function ($q) use ($request) {
                $q->where('name', 'like', '%' . $request->input('search') . '%');
                  //country name search
                  $q->orWhereHas('country', function ($q) use ($request) {
                      $q->where('name', 'like', '%' . $request->input('search') . '%');
                  });
            });
        }
        $university = $query->get();
        return $this->sendResponse($university, 'University retrieved successfully.');
    }
    /**
     * Display the specified university.
     *
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function show($id)
    {
        $university = University::with('country:id,name')->findOrFail($id);
        return $this->sendResponse($university, 'University retrieved successfully.');
    }
    /**
     * Store a newly created university in storage.
     *
     * @param UniversityRequest $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function store(UniversityRequest $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            $data = $request->validated();
            $university = University::create($data);
            return $this->sendResponse($university, 'University created successfully.');
        }, 'University creation failed');
    }
    /**
     * Update the specified university in storage.
     *
     * @param UniversityRequest $request
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */ 
    public function update(UniversityRequest $request, $id)
    {
        return $this->handleWithTryCatch(function () use ($request, $id) {
            $data = $request->validated();
            $university = University::findOrFail($id);
            $university->update($data);
            return $this->sendResponse($university, 'University updated successfully.');
        }, 'University update failed');
    }

    /**
     * Remove the specified university from storage.
     *
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function destroy($id)
    {
        return $this->handleWithTryCatch(function () use ($id) {
            $university = University::findOrFail($id);
            $university->delete();
            return $this->sendResponse([], 'University deleted successfully.');
        }, 'University deletion failed');
    }
}







