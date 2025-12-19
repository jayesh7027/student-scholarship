<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class ProfileRequest extends FormRequest
{
    public function authorize()
    {
        return true;
    }

    public function rules()
    {
        return [
            'first_name' => 'required|string|max:255',
            'middle_name' => 'required|string|max:255',
            'last_name' => 'required|string|max:255',
            'phone_number' => 'nullable|string|max:10',
            'address' => 'nullable|string',
            'birthdate' => 'required|date',
            'gender' => 'required|string|in:Male,Female,Other',

        ];
    }

    /**
     * Get the validation messages that apply to the request.
     *
     * @return array<string, string>
     */
    public function messages()
    {
        return [
            'first_name.required' => 'First name is required.',
            'middle_name.required' => 'Middle name is required.',
            'last_name.required' => 'Last name is required.',
            'phone_number.max' => 'Phone number cannot exceed 10 characters.',
            'birthdate.required' => 'Birthdate is required.',
            'gender.required' => 'Gender is required.',
        ];
    }
}
