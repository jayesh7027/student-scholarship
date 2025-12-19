<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Models\BaseModel;
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Models\Traits\HasFileUrl;

class Application extends BaseModel
{
    use HasFactory, SoftDeletes, HasFileUrl;

   


    protected $fillable = [
        'id',
        'dob',
        'first_name',
        'middle_name',
        'last_name',
        'gender',
        'identity_proof',
        'resume',
        'photo',
        'mobile_no',
        'telephone_no',
        'email',
        'applicant_occupation',
        'address',
        'city',
        'state',
        'country',
        'pin_code',
        'permanent_same_as',
        'permanent_address',
        'permanent_city',
        'permanent_state',
        'permanent_country',
        'permanent_pin_code',
        'parent_profession',
        'heard_about',
        'other_source',
        'admission_conditional',
        'institution_name',
        'proposed_city',
        'proposed_country',
        'offer_letter',
        'subject',
        'degree',
        'course_name',
        'university_address',
        'proposed_pin_code',
        'date_from',
        'date_to',
        'course_duration_months',
        'total_tuition_fee',
        'health_insurance',
        'living_allowance',
        'travel_allowance',
        'fee_statement',
        'total_allowance',
        'applied_grants',
        'grants_concession',
        'grants_concession_amount',
        'grant_proof',
        'other_sources',
        'other_sources_amount',
        'other_sources_fund_proof',
        'fund_required',
        'institute_test_scores',
        'toefl_score',
        'toefl_upload',
        'ielts_score',
        'ielts_upload',
        'gre_quantitative_score',
        'gre_verbal_score',
        'gre_writing_score',
        'gre_total_score',
        'gre_upload',
        'purposed_course_desc',
        'prev_applied_scholarship',
        'prev_applied_year',
        'prev_applied_place',
        'living_continuously',
        'received_other_grant',
        'received_other_grant_year',
        'received_other_grant_name',
        'sign_first_name',
        'sign_last_name',
        'sign_date',
        'sign_place',
        'status',
        'application_status_id',
    'year',
    'notification_flag',
    ];

    public $incrementing = false; // Disable auto-increment
    protected $keyType = 'string'; // Tell Laravel the key is a string (UUID)


    public function getIdentityProofAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getResumeAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getPhotoAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getOfferLetterAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getFeeStatementAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getGrantProofAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getOtherSourcesFundProofAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getToeflUploadAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getIeltsUploadAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }
    public function getGreUploadAttribute($file)
    {
        return $this->fileUrlOrNull($file);
    }

    // Relationships
    public function education()
    {
        return $this->hasOne(ApplicationEducation::class, 'application_id', 'id');
    }
    public function references()
    {
        return $this->hasMany(ApplicationReference::class, 'application_id');
    }

    public function work_experiences()
    {
        return $this->hasMany(ApplicationWorkExperiance::class, 'application_id');
    }
}