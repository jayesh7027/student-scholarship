<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Models\BaseModel;

class ApplicationComment extends BaseModel
{
    use HasFactory,SoftDeletes;

    protected $fillable = [
        'id',
        'application_id',
        'user_id',
        'comment',
        'year',
    ];

    public $incrementing = false; // Disable auto-increment
    protected $keyType = 'string'; // Tell Laravel the key is a string (UUID)

    public function application()
    {
        return $this->belongsTo(Application::class);
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }
}
