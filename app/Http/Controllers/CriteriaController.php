<?php

namespace App\Http\Controllers;
use App\Http\Requests\CriteriaRequest;
use App\Models\Criteria;
use Illuminate\Http\Request;    

class CriteriaController extends Controller
{
    
    /**
     * Display a listing of the criteria.
     *
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    
    public function index(Request $request)
    {
        $query = Criteria::query();

        if ($request->filled('year')) {
            $query->where('year', $request->input('year'));
        } else {
            $query->where('year', date('Y'));
        }

        if ($request->filled('search')) {
            $query->where('name', 'like', '%' . $request->input('search') . '%');
        }
        $criteria = $query->get();
        return $this->sendResponse($criteria, 'Criteria retrieved successfully.');
    }
    /**
     * Display the specified criteria.
     *
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function show($id)
    {
        $criteria = Criteria::findOrFail($id);                      
        return $this->sendResponse($criteria, 'Criteria retrieved successfully.');
    }   
    /**
     * Store a newly created criteria in storage.
     *
     * @param CriteriaRequest $request
     * @return \Illuminate\Http\JsonResponse
     */        
    public function store(CriteriaRequest $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            $data = $request->validated();
            $criteria = Criteria::create($data);
            return $this->sendResponse($criteria, 'Criteria created successfully.');
        }, 'Criteria creation failed');
    }
    /**
     * Update the specified criteria in storage.
     *
     * @param CriteriaRequest $request
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */    
    public function update(CriteriaRequest $request, $id)
    {
        return $this->handleWithTryCatch(function () use ($request, $id) {
            $data = $request->validated();
            $criteria = Criteria::findOrFail($id);
            $criteria->update($data);
            return $this->sendResponse($criteria, 'Criteria updated successfully.');
        }, 'Criteria update failed');
    }
    /**
     * Remove the specified criteria from storage.
     *
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function destroy($id)
    {
        return $this->handleWithTryCatch(function () use ($id) {
            $criteria = Criteria::findOrFail($id);
            $criteria->delete();
            return $this->sendResponse([], 'Criteria deleted successfully.');
        }, 'Criteria deletion failed');
    }
}







