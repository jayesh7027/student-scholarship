<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\ApplicationStatus;

class ApplicationStatusSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $statuses = [
            ['status_name' => 'Schedule Interview', 'category' => 'Interview'],
            ['status_name' => 'Scheduled', 'category' => 'Interview'],
            ['status_name' => 'Submitted Applicants', 'category' => 'Applications'],
            ['status_name' => 'Flagged Applicants', 'category' => 'Applications'],
            ['status_name' => 'Cut off Applicants', 'category' => 'Applications'],
            ['status_name' => 'Approved Applicants', 'category' => 'Applications'],
            ['status_name' => 'Recommended for Preliminary', 'category' => 'Applications'],
            ['status_name' => 'Not Recommended', 'category' => 'Applications'],
            ['status_name' => 'Shortlisted for Preliminary', 'category' => 'Applications'],
            ['status_name' => 'Reserve Scholars', 'category' => 'Applications'],
            ['status_name' => 'Not Shortlisted for Preliminary', 'category' => 'Applications'],
            ['status_name' => 'Recommended for Final', 'category' => 'Applications'],
            ['status_name' => 'Selected Scholars', 'category' => 'Applications'],
            ['status_name' => 'Rejected Applicants', 'category' => 'Applications'],
            ['status_name' => 'Not Applicable', 'category' => 'Applications'],
            ['status_name' => 'Application Withdrawn', 'category' => 'Applications']
        ];

        foreach ($statuses as $status) {
            ApplicationStatus::create($status);
        }
    }
}
