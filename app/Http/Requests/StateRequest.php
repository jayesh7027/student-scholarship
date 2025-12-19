<?php
namespace App\Http\Requests;

use App\Http\Requests\BaseApiRequest;

class StateRequest extends BaseApiRequest
{
    public function authorize()
    {
        return true;
    }

    public function rules()
    {
        $id = $this->route('state');
        
        return [
            'name' => 'required|string|unique:states,name,' . $id . '|max:255',
            'code' => 'required|string|unique:states,code,' . $id . '|max:10',
            'country_id' => 'required|exists:countries,id',
            'year' => 'nullable',
        ];
    }
}
