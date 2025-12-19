<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('application_education', function (Blueprint $table) {
            $table->uuid('id')->primary();
            $table->uuid('application_id')->nullable();
            $table->tinyInteger('ug_final_year_result_pending')->nullable();

            $table->string('sub_portfolio_doc')->nullable();
            $table->string('sub_writing_sample')->nullable();
            $table->string('sub_portfolio_writing_sample')->nullable();
            $table->string('sub_website_url')->nullable();
            $table->string('sub_video_url')->nullable();
            $table->string('sub_video_username')->nullable();
            $table->string('sub_video_password')->nullable();
            $table->string('ug_academic_award')->nullable();
            $table->string('ug_extracurricul_atta')->nullable();
            $table->timestamps();
            $table->softDeletes();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('application_education');
    }
};
