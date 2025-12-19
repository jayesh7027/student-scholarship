<?php

namespace App\Http\Requests;

use App\Http\Requests\BaseApiRequest;

class LoginRequest extends BaseApiRequest
{
     public function authorize()
    {
        return true;
    }
    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, \Illuminate\Contracts\Validation\ValidationRule|array<mixed>|string>
     */ 
    public function rules()
    {
        return [
            'email' => 'required|email',
            'password' => 'required|string',
        ];
    }
    
}
