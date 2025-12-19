<?php
namespace App\Http\Requests;

use App\Http\Requests\BaseApiRequest;

class UniversityRequest extends BaseApiRequest
{
    public function authorize()
    {
        return true;
    }

    public function rules()
    {
        $id = $this->route('university');

        return [
            'name' => 'required|string|unique:universities,name,' . $id . '|max:255',
            'country_id' => 'required|exists:countries,id',
            'year' => 'nullable',
        ];
    }
}
