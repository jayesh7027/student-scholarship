<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\ValidationException;

class BaseApiRequest extends FormRequest
{
    
    /**
     * Handle a failed validation attempt.
     *
     * @param \Illuminate\Contracts\Validation\Validator $validator
     * @throws \Illuminate\Http\Exceptions\HttpResponseException
     */
    protected function failedValidation(\Illuminate\Contracts\Validation\Validator $validator)
    {
        $response = response()->json([
            'success' => false,
            'message' => 'Validation errors',
            'errors' => $validator->errors()
        ], 422);

        throw new \Illuminate\Http\Exceptions\HttpResponseException($response);
    }
    /**
     * This function checks for unexpected fields in the request
     * and throws an exception if any are found.
     */
    public function validateResolved()
    {
        $this->sanitize();  // Sanitize input before validation                     
        parent::validateResolved();
    }

    /**
     * This function checks for unexpected fields in the request
     * and throws an exception if any are found.
     */
    protected function passedValidation()
    {
        // Allowed keys from rules
        $allowedKeys = array_keys($this->rules());

        // Incoming request keys
        $requestKeys = array_keys($this->all());

        // Find unexpected fields
        $extraKeys = array_diff($requestKeys, $allowedKeys);

        if (!empty($extraKeys)) {

            $response = response()->json([
                'success' => false,
                'message' => 'Validation errors',
                'errors' => 'Unexpected fields found in request: ' . implode(', ', $extraKeys)
            ], 422);

            throw new \Illuminate\Http\Exceptions\HttpResponseException($response);
        }
    }

     /**
     * This function to remove html tags (sanitize incoming request data)
     */
    public function sanitize()
    {   
        if (!$this->isMethod('post') && !$this->isMethod('put')) {
            return;
        }
        $input = $this->all();

        array_walk_recursive($input, function (&$value) {
            if (is_string($value)) {
            // Remove HTML tags, trim whitespace, and normalize whitespace
            $value = preg_replace('/\s+/', ' ', strip_tags(trim($value)));
            }
        });
        
        // Only replace if input was actually modified
        if ($input !== $this->all()) {
            $this->replace($input);
        }
    }
}
