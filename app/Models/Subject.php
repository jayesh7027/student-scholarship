<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Models\BaseModel;

class Subject extends BaseModel
{
    use HasFactory, SoftDeletes;
    protected $fillable = [
        'id', 
        'name', 
        'display_name', 
        'display_order', 
        'percentage_cutoff', 
        'cgpa_cutoff', 
        'gpa_cutoff', 
        'type', 
        'year'
    ];

    public $incrementing = false; // Disable auto-increment
    protected $keyType = 'string'; // Tell Laravel the key is a string (UUID)
}
