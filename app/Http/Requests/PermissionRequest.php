<?php
namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class PermissionRequest extends FormRequest
{
    public function authorize()
    {
        return true;
    }

    public function rules()
    {
        return [
            'role_id' => 'nullable|exists:roles,id',
            'menu_ids' => 'nullable',
            'year' => 'nullable|integer|min:1900|max:2100',
        ];
    }
}
