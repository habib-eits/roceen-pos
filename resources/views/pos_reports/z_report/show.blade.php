@extends('template.pos.print')
@section('title','Z Report')
@section('content')

<style>
    .summary-table {
        width: 100%;
        margin-bottom: 10px;
        margin-bottom: 10px;
    }

    .summary-table tr td {
        padding: 1px 0;
    }

    .summary-table tr td:first-child {
        text-align: left;
    }

    .summary-table tr td:last-child {
        text-align: right;
    }
    .description {
        font-size: 7px;
    }

</style>
<style>
        * {
            font-size: 12px;
            /* font-family: monospace; Use a monospaced font */
            font-family: 'Ubuntu', sans-serif;
            margin: 0;
            padding: 0;
            line-height: 24px;

        }

        .container {
            width: 70mm; /* Standard thermal paper width */
            margin: 0 auto;
            padding: 5px;
        }

        .header {
            margin-top:0px;
            text-align: center;
        }
        .header div {
            font-size: 14px;
            line-height: 20px;
            font-weight: bold;
        }
        .header img{
            width: 270px; 
            height: auto;
        }

        .title {
            font-size: 12px;
            font-weight: bold;
            margin-bottom: 5px;
        }

        .date {
            font-size: 10px;
            margin-bottom: 5px;
        }

        .divider {
            border-top: 1px dashed #000;
        }

        
        .register-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
            border: 1px solid black;
        }

        .register-table th,
        .register-table td {
            /* border: 1px solid #000; */
            font-size: 9px;
            border: 1px solid black;
            text-align: center;
        }

        .register-table th {
            background-color: #f0f0f0;
        }

        @media print {
            .hidden-print {
                display: none !important;
            }
            @page {
                size: 70mm auto; /* Width 80mm, height auto */

            }
        }
    </style>

    <div class="container">
        <div class="header">
            <div class="title">Z REPORT</div>
            <div class="date">{{ date('d-m-Y', strtotime($startDate)) }} to {{ date('d-m-Y', strtotime($endDate)) }}</div>
        </div>

        <div class="divider"></div>

        <table class="summary-table">
            @foreach ($data as $row)
            <tr>
                <td>{{ $row['name'] }}</td>
                <td>{{ number_format($row['amount'], 2) }}</td>
            </tr>
            @endforeach
        </table>

        <div class="divider"></div>

        <div class="title" style="text-align: center; margin: 5px 0;">Cash Register History</div>
        <table class="register-table">
            <tr>
                <th>Name</th>
                <th>Opening</th>
                <th>Amount</th>
                <th>Closing</th>
                <th>Amount</th>
            </tr>
            @forelse ($cashRegisterHistory as $history)
            <tr>
                <td>{{ $history->user->name }}</td>
                <td>{{ date('d/m h:i', strtotime($history->opened_at)) }}</td>
                <td style="">{{ number_format($history->opening_cash, 2) }}</td>
                @if($history->status == 1)
                    <td colspan="2" style="font-style:italic">Active</td>
                @else
                    <td style="">{{ number_format($history->closing_cash, 2) }}</td>
                    <td>{{ date('d/m h:i', strtotime($history->closed_at)) }}</td>
                @endif
            </tr>
            @empty
            <tr>
                <td colspan="5" style="text-align: center;font-style:italic">No data found</td>
            </tr>
            @endforelse
        </table>

        
        <div style="text-align: center; font-size: 9px; margin-top: 10px;">
            *** End of Report ***
        </div>
        <br>
        <hr>
    </div>
@endsection