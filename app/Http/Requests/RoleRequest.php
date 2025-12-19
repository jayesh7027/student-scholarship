<?php
namespace App\Http\Requests;

use App\Http\Requests\BaseApiRequest;

class RoleRequest extends BaseApiRequest
{
    public function authorize()
    {
        return true;
    }
    
    //display_name unique validation but not update time in same record write it now
    public function rules()
    {
        $id = $this->route('role');
        
        return [
            'name' => 'required|string|unique:roles,name,' . $id . '|max:255',
            'display_name' => 'required',
            'year'  => 'nullable',
        ];
    }

    // public function rules()
    // {
    //     return [
    //         'name' => 'required|string|unique:roles,name|max:255',
    //         'display_name' => 'required|string|unique:roles,display_name|max:255',
    //         'year'  => 'nullable', 
    //     ];
    // }
}
