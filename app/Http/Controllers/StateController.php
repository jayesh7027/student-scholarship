<?php

namespace App\Http\Controllers;
use App\Http\Requests\StateRequest;
use App\Models\State;
use Illuminate\Http\Request;    

class StateController extends Controller
{
    /**
     * Display a listing of the states.
     *
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function index(Request $request)
    {
        
        $query = State::with('country:id,name');

        if ($request->filled('year')) {
            $query->where('year', $request->input('year'));
        } else {
            $query->where('year', date('Y'));
        }

        if ($request->filled('search')) {
            $query->where(function ($q) use ($request) {
                $q->where('name', 'like', '%' . $request->input('search') . '%')
                  ->orWhere('code', 'like', '%' . $request->input('search') . '%');
                  //country name search
                  $q->orWhereHas('country', function ($q) use ($request) {
                      $q->where('name', 'like', '%' . $request->input('search') . '%');
                  });
            });
        }
        $state = $query->get();
        return $this->sendResponse($state, 'State retrieved successfully.');
    }
    /**
     * Display the specified state.
     *
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function show($id)
    {       
        $state = State::with('country:id,name')->findOrFail($id);
        return $this->sendResponse($state, 'State retrieved successfully.');
    }   
    /**
     * Store a newly created state in storage.
     *
     * @param StateRequest $request
     * @return \Illuminate\Http\JsonResponse
     */    
    public function store(StateRequest $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            $data = $request->validated();
            $state = State::create($data);
            return $this->sendResponse($state, 'State created successfully.');
        }, 'State creation failed');
    }
    /**
     * Update the specified state in storage.
     *
     * @param StateRequest $request
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */    
    public function update(StateRequest $request, $id)
    {
        return $this->handleWithTryCatch(function () use ($request, $id) {
            $data = $request->validated();
            $state = State::findOrFail($id);
            $state->update($data);
            return $this->sendResponse($state, 'State updated successfully.');
        }, 'State update failed');
    }
    /**
     * Remove the specified state from storage.
     *
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function destroy($id)
    {
        return $this->handleWithTryCatch(function () use ($id) {
            $state = State::findOrFail($id);
            $state->delete();
            return $this->sendResponse([], 'State deleted successfully.');
        }, 'State deletion failed');
    }
}







