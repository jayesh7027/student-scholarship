<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Models\BaseModel;

class ApplicationButton extends BaseModel
{
    use HasFactory,SoftDeletes;

    protected $fillable = [
        'id',
        'label',
        'btn_class',
        'status',
    ];

    public $incrementing = false; // Disable auto-increment
    protected $keyType = 'string'; // Tell Laravel the key is a string (UUID)
}
