<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Models\BaseModel;
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Models\Traits\HasFileUrl;

class ApplicationEducation extends BaseModel
{
    use HasFactory, SoftDeletes, HasFileUrl;

    protected $fillable = [
        'id',
        'application_id',
        'ug_final_year_result_pending',
        'sub_portfolio_doc',
        'sub_writing_sample',
        'sub_portfolio_writing_sample',
        'sub_website_url',
        'sub_video_url',
        'sub_video_username',
        'sub_video_password',
        'ug_academic_award',
        'ug_extracurricul_atta',
    ];

    public $incrementing = false; // Disable auto-increment
    protected $keyType = 'string'; // Tell Laravel the key is a string (UUID)

    public function getSubPortfolioDocAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getSubWritingSampleAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getSubPortfolioWritingSampleAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getUgAcademicAwardAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getUgExtracurriculAttaAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }



    public function educationDetails()
    {
        return $this->hasMany(ApplicationEducationDetail::class, 'education_id','id');
    }
}
