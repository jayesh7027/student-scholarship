<?php

namespace App\Http\Controllers;
use App\Http\Requests\CountryRequest;
use App\Models\Country;
use Illuminate\Http\Request;    

class CountryController extends Controller
{
    /**
     * Display a listing of countries.
     *
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function index(Request $request)
    {
        $query = Country::query();

        if ($request->filled('year')) {
            $query->where('year', $request->input('year'));
        } else {
            $query->where('year', date('Y'));
        }

        if ($request->filled('search')) {
            $query->where(function ($q) use ($request) {
                $q->where('name', 'like', '%' . $request->input('search') . '%')
                  ->orWhere('code', 'like', '%' . $request->input('search') . '%');
            });
        }
        $country = $query->get();
        return $this->sendResponse($country, 'Countries retrieved successfully.');
    }
    /**
     * Display the specified country.
     *
     * @param string $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function show($id)
    {
        $country = Country::findOrFail($id);
        return $this->sendResponse($country, 'Country retrieved successfully.');
    }
    /**
     * Store a newly created country in storage.
     *
     * @param CountryRequest $request
     * @return \Illuminate\Http\JsonResponse
     */ 
    public function store(CountryRequest $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            $data = $request->validated();
            $country = Country::create($data);
            return $this->sendResponse($country, 'Country created successfully.');
        }, 'Country creation failed');
    }
    /**
     * Update the specified country in storage.
     *
     * @param CountryRequest $request
     * @param string $id
     * @return \Illuminate\Http\JsonResponse
     */ 
    public function update(CountryRequest $request, $id)
    {
        return $this->handleWithTryCatch(function () use ($request, $id) {
            $data = $request->validated();
            $country = Country::findOrFail($id);
            $country->update($data);
            return $this->sendResponse($country, 'Country updated successfully.');
        }, 'Country update failed');
    }
    /**
     * Remove the specified country from storage.
     *
     * @param string $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function destroy($id)
    {
        return $this->handleWithTryCatch(function () use ($id) {
            $country = Country::findOrFail($id);
            $country->delete();
            return $this->sendResponse([], 'Country deleted successfully.');
        }, 'Country deletion failed');
    }
}







