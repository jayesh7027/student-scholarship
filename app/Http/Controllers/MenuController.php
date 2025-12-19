<?php

namespace App\Http\Controllers;
use App\Http\Requests\MenuRequest;
use App\Models\Menu;
use Illuminate\Http\Request;    

class MenuController extends Controller
{
   
    /**
     * Display a listing of the menus.
     *
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function index(Request $request)
    {
        //pagination
        $query = Menu::query();

        if ($request->filled('search')) {
            $query->where('name', 'like', '%' . $request->input('search') . '%');
        }
        if ($request->filled('year')) {
            $query->where('year', $request->input('year'));
        } else {
            $query->where('year', date('Y'));
        }

        $menu = $query->get();
        return $this->sendResponse($menu, 'Menu retrieved successfully.');
    }
    /**
     * Display the specified menu.
     *
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function show($id)
    {
        $menu = Menu::findOrFail($id);
        return $this->sendResponse($menu, 'Menu retrieved successfully.');
    }
    
    /**
     * Store a newly created menu in storage.
     *
     * @param MenuRequest $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function store(MenuRequest $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            $data = $request->validated();
            $menu = Menu::create($data);
            return $this->sendResponse($menu, 'Menu created successfully.');
        }, 'Menu creation failed');
    }
    
    /**
     * Update the specified menu in storage.
     *
     * @param MenuRequest $request
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function update(MenuRequest $request, $id)
    {
        return $this->handleWithTryCatch(function () use ($request, $id) {
            $data = $request->validated();
            $menu = Menu::findOrFail($id);
            $menu->update($data);
            return $this->sendResponse($menu, 'Menu updated successfully.');
        }, 'Menu update failed');
    }

    /**
     * Remove the specified menu from storage.
     *
     * @param int $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function destroy($id)
    {
        return $this->handleWithTryCatch(function () use ($id) {
            $menu = Menu::findOrFail($id);
            $menu->delete();
            return $this->sendResponse([], 'Menu deleted successfully.');
        }, 'Menu deletion failed');
    }
}







