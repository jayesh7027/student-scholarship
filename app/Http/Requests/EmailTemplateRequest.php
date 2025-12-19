<?php
namespace App\Http\Requests;

use App\Http\Requests\BaseApiRequest;

class EmailTemplateRequest extends BaseApiRequest
{
    public function authorize()
    {
        return true;
    }

    public function rules()
    {
        
        $id = $this->route('template');

        return [
            'slug' => 'required|string|unique:email_templates,slug,' . $id . '|max:255',
            'subject' => 'required|string|max:255',
            'description' => 'required|string',
            'year' => 'nullable',
        ];
    }
}
