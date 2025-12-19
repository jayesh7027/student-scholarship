<?php
namespace App\Http\Requests;

use App\Http\Requests\BaseApiRequest;

class CountryRequest extends BaseApiRequest
{
    public function authorize()
    {
        return true;
    }

    public function rules()
    {
        $id = $this->route('country');
        
        return [
            'name' => 'required|string|unique:countries,name,' . $id . '|max:255',
            'code' => 'required|string|unique:countries,code,' . $id . '|max:10',
            'icon_class' => 'required|string|max:255',
            'currency' => 'required|string|max:50',
            'monthly_allowance' => 'required|string|max:50',
            'travel_allowance' => 'required|string|max:50',
            'funds' => 'required|string|max:50',
            'year' => 'nullable',
        ];
    }
}
