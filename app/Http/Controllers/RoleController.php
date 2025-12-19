<?php

//Role crud operations based on the role model sanctum API token authentication and save requst direct not create and using RoleRequest also handleWithTryCatch
namespace App\Http\Controllers;

use App\Http\Requests\RoleRequest;
use App\Models\Role;
use Illuminate\Http\Request;

class RoleController extends Controller
{

    /**
     * Display a listing of the roles.
     *
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function index(Request $request)
    {
        $query = Role::query();

        if ($request->filled('year')) {
            $query->where('year', $request->input('year'));
        } else {
            $query->where('year', date('Y'));
        }

        if ($request->filled('search')) {
            $query->where(function ($q) use ($request) {
                $q->where('name', 'like', '%' . $request->input('search') . '%')
                    ->orWhere('display_name', 'like', '%' . $request->input('search') . '%');
            });
        }
        $roles = $query->get();
        return $this->sendResponse($roles, 'Roles retrieved successfully.');
    }
    /**
     * Display the specified role.
     *
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function show($id)
    {
        $role = Role::findOrFail($id);
        return $this->sendResponse($role, 'Role retrieved successfully.');
    }
    /**
     * Store a newly created role in storage.
     *
     * @param RoleRequest $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function store(RoleRequest $request)
    {
         dd($request);exit;
        // return $this->handleWithTryCatch(function () use ($request) {
        //     $data = $request->validated();
           
        //     $role = Role::create($data);
        //     return $this->sendResponse($role, 'Role created successfully.');
        // }, 'Role creation failed');
    }
    /**
     * Update the specified role in storage.
     *
     * @param RoleRequest $request
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function update(RoleRequest $request, $id)
    {
        return $this->handleWithTryCatch(function () use ($request, $id) {
            $data = $request->validated();
            $role = Role::findOrFail($id);
            $role->update($data);
            return $this->sendResponse($role, 'Role updated successfully.');
        }, 'Role update failed');
    }
    /**
     * Remove the specified role from storage.
     *
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function destroy($id)
    {
        return $this->handleWithTryCatch(function () use ($id) {
            $role = Role::findOrFail($id);
            $role->delete();
            return $this->sendResponse([], 'Role deleted successfully.');
        }, 'Role deletion failed');
    }
}
