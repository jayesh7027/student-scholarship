<?php
namespace App\Http\Requests;

use App\Http\Requests\BaseApiRequest;

class ApplicationRequest extends BaseApiRequest
{
    public function authorize()
    {
        return true;
    }

    public function rules()
    {
        return [
            'email' => 'required|email'
        ];
    }
    
}
