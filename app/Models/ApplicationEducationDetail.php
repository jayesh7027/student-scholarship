<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Models\BaseModel;
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Models\Traits\HasFileUrl;

class ApplicationEducationDetail extends BaseModel
{
    use HasFactory, SoftDeletes, HasFileUrl;

    protected $fillable = [
        'id',
        'education_id',
        'ug_degree',
        'ug_final_year',
        'ug_university',
        'ug_subject',
        'ug_score_type',
        'ug_score',
        'ug_country',
        'ug_state',
        'ug_city',
        'ug_university_address',
        'ug_final_year_marksheet',
        'ug_back_in_india',
        'ug_past_score_type',
        'perc_first_year',
        'perc_sec_year',
        'perc_third_year_applicable',
        'perc_third_year',
        'perc_fourth_year_applicable',
        'perc_fourth_year',
        'perc_fifth_year_applicable',
        'perc_fifth_year',
        'ug_marksheet_first',
        'ug_marksheet_sec',
        'ug_marksheet_third',
        'ug_marksheet_fourth',
        'ug_marksheet_fifth'
    ];

    public $incrementing = false; // Disable auto-increment
    protected $keyType = 'string'; // Tell Laravel the key is a string (UUID)


    public function getUgFinalYearMarksheetAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getUgMarksheetFirstAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getUgMarksheetSecAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getUgMarksheetThirdAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getUgMarksheetFourthAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getUgMarksheetFifthAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
}
