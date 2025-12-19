<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Models\BaseModel;

class FormSection extends BaseModel
{
    use HasFactory, SoftDeletes;

    public $incrementing = false; // Disable auto-increment
    protected $keyType = 'string'; // Tell Laravel the key is a string (UUID)

    protected $fillable = [
        'id', // include this if you're setting UUID manually
        'name',
        'label',
        'info_text',
        'sort_order',
        'visible',
        'conditions',
    ];

    public function formFields()
    {
        return $this->hasMany(FormField::class, 'form_section_id', 'id');
    }
}
