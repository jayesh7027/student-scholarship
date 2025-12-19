<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Models\BaseModel;

class FormField extends BaseModel
{
    use HasFactory, SoftDeletes;

    public $incrementing = false; // Disable auto-increment
    protected $keyType = 'string'; // Tell Laravel the key is a string (UUID)

    protected $fillable = [
        'id',
        'form_section_id',
        'name',
        'label',
        'type',
        'options',
        'default_value',
        'required',
        'visible',
        'computed',
        'class',
        'fid',
        'placeholder',
        'pattern',
        'add_more',
        'sort_order',
        'max_length',
        'min_length',
        'validations',
        'info_text',
        'tooltip',
        'table',
        'column',
    ];

    public function formSection()
    {
        return $this->belongsTo(FormSection::class, 'form_section_id', 'id');
    }
}
