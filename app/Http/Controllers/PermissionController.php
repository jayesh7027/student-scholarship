<?php
namespace App\Http\Controllers;

use App\Models\Permission;
use App\Http\Requests\PermissionRequest;
use Illuminate\Http\Request;
use App\Traits\ApiResponser;

class PermissionController extends Controller
{
    
    /**
     * Display a listing of the permissions.
     *
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */    
    public function index()
    {
        $query = Permission::query();
        $year = request('year');
        if ($year) {
            $query->where('year', $year);
        }
        $permissions = $query->get();
        return $this->sendResponse($permissions, 'Permissions retrieved successfully.');
    }
    /**
     * Display the specified permission.
     *
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function show($id)
    {
        $permission = Permission::findOrFail($id);
        return $this->sendResponse($permission, 'Permission retrieved successfully.');
    }

    /**
     * Store a newly created permission in storage.
     *
     * @param PermissionRequest $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function store(PermissionRequest $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            $data = $request->validated();
            // Ensure menu_ids is stored as JSON
            if (isset($data['menu_ids']) && is_array($data['menu_ids'])) {
                $data['menu_ids'] = json_encode($data['menu_ids']);
            }
            $permission = Permission::create($data);
            return $this->sendResponse($permission, 'Permission created successfully.');
        }, 'Permission creation failed');
    }

    /**
     * Update the specified permission in storage.
     *
     * @param PermissionRequest $request
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function update(PermissionRequest $request, $id)
    {
        return $this->handleWithTryCatch(function () use ($request, $id) {
            $data = $request->validated();
            if (isset($data['menu_ids']) && is_array($data['menu_ids'])) {
                $data['menu_ids'] = json_encode($data['menu_ids']);
            }
            $permission = Permission::findOrFail($id);
            $permission->update($data);
            return $this->sendResponse($permission, 'Permission updated successfully.');
        }, 'Permission update failed');
    }

    /**
     * Remove the specified permission from storage.
     *
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function destroy($id)
    {
        return $this->handleWithTryCatch(function () use ($id) {
            $permission = Permission::findOrFail($id);
            $permission->delete();
            return $this->sendResponse([], 'Permission deleted successfully.');
        }, 'Permission deletion failed');
    }
}
