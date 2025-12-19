<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Models\BaseModel;
use Illuminate\Database\Eloquent\SoftDeletes;

class ApplicationReference extends BaseModel
{
    use HasFactory,SoftDeletes;

    protected $fillable = [
        'id',
        'application_id',
        'ref_fullname',
        'ref_institution',
        'ref_designation',
        'ref_email',
        'ref_phone_number',
        'ref_address',
    ];

    public $incrementing = false; // Disable auto-increment
    protected $keyType = 'string'; // Tell Laravel the key is a string (UUID)
}
