<?php
namespace App\Http\Requests;

use App\Http\Requests\BaseApiRequest;

class CriteriaRequest extends BaseApiRequest
{
    public function authorize()
    {
        return true;
    }

    public function rules()
    {
        $id = $this->route('criterion');
        
        return [
            'name' => 'required|string|unique:criterias,name,' . $id . '|max:255',
            'value' => 'nullable|string|max:255',
            'year' => 'nullable|integer|min:1900|max:2100',
        ];
    }
}
