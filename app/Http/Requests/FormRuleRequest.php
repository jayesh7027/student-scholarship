<?php
namespace App\Http\Requests;

use App\Http\Requests\BaseApiRequest;

class FormRuleRequest extends BaseApiRequest
{
    public function authorize()
    {
        return true;
    }

    public function rules()
    {
        return [
            'source_field_key' => 'required|string',
            'target_field_key' => 'required|string',
            'rule_type' => 'required|string',
            'value' => 'nullable',
            'formula' => 'nullable',
            'action' => 'required|string',
            'required' => 'boolean',
        ];
    }

    public function messages()
    {
        return [
            'source_field_key.required' => 'Source field key is required.',
            'source_field_key.uuid' => 'Source field key must be a valid UUID.',
            'target_field_key.required' => 'Target field key is required.',
            'target_field_key.uuid' => 'Target field key must be a valid UUID.',
            'rule_type.required' => 'Rule type is required.',
            'action.required' => 'Action is required.',
            'required.boolean' => 'Required must be true or false.',
        ];
    }
}
