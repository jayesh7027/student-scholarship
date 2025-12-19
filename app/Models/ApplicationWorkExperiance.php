<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Models\BaseModel;
use Illuminate\Database\Eloquent\SoftDeletes;

class ApplicationWorkExperiance  extends BaseModel
{
    use HasFactory,SoftDeletes;

    protected $fillable = [
        'id',
        'application_id',
        'exp_organization',
        'exp_designation',
        'exp_start_date',
        'exp_end_date',
        'exp_achievements_desc',
    ];

    public $incrementing = false; // Disable auto-increment
    protected $keyType = 'string'; // Tell Laravel the key is a string (UUID)
}
