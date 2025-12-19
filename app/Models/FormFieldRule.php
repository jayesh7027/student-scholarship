<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Models\BaseModel;

class FormFieldRule extends BaseModel
{
    use HasFactory, SoftDeletes;

    public $incrementing = false; // Disable auto-increment
    protected $keyType = 'string'; // Tell Laravel the key is a string (UUID)

    protected $fillable = [
        'id',
        'source_field_id',
        'target_field_id',
        'rule_type',
        'value',
        'formula',
        'action',
        'required',
        'year'
    ];
}
