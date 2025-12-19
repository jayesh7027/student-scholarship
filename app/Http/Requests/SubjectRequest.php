<?php
namespace App\Http\Requests;

use App\Http\Requests\BaseApiRequest;

class SubjectRequest extends BaseApiRequest
{
    public function authorize()
    {
        return true;
    }

    public function rules()
    {
        $id = $this->route('subject');

        return [
            'name' => 'required|string|unique:subjects,name,' . $id . '|max:255',
            'display_name' => 'required|string|unique:subjects,display_name,' . $id . '|max:255',
            'display_order' => 'nullable',
            'percentage_cutoff' => 'nullable',
            'cgpa_cutoff' => 'nullable',
            'gpa_cutoff' => 'nullable',
            'type' => 'nullable|in:Imperial,Excluded,Normal',
            'year' => 'nullable',
        ];
    }
}
