<?php
namespace App\Http\Requests;

use App\Http\Requests\BaseApiRequest;

class MenuRequest extends BaseApiRequest
{
    public function authorize()
    {
        return true;
    }

    public function rules()
    {
        $id = $this->route('menu');

        return [
            'parent_id' => 'nullable',
            'name' => 'required|string|unique:menus,name,' . $id . '|max:255',
            'display_name' => 'required|string|unique:menus,display_name,' . $id . '|max:255',
            'url' => 'required|string|unique:menus,url,' . $id . '|max:255',
            'display_order' => 'nullable|string|max:50',
            'css_class' => 'nullable|string|max:255',
            'year' => 'nullable',
        ];
    }
}
