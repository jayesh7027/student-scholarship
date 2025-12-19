<?php
namespace App\Http\Requests;

use App\Http\Requests\BaseApiRequest;

class RegisterRequest extends BaseApiRequest
{
    public function authorize()
    {
        return true;
    }

    public function rules()
    {
        return [
            'first_name' => 'required|string|max:255',
            'last_name' => 'required|string|max:255',
            'email' => 'required|email|unique:users,email',
            'password' => 'required|string|min:8|confirmed|regex:/^(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).+$/',
            'phone_number' => 'required|string|max:10',
            'role_id' => 'required',
            'password_confirmation' => 'required|string|min:8|same:password',
            'year' => 'nullable|integer|min:1900|max:2100',
            'middle_name' => 'nullable|string|max:255',
        ];
    }
}
