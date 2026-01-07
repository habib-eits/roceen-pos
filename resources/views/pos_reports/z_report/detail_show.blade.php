<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>@yield('title')</title>

</head>

<body>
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
            line-height: 20px;

        }

        .container {
            width: 70mm;
            /* Standard thermal paper width */
            margin: 0 auto;
            padding: 5px;
        }

        .header {
            margin-top: 0px;
            text-align: center;
        }

        .header div {
            font-size: 14px;
            line-height: 20px;
            font-weight: bold;
        }

        .header img {
            width: 270px;
            height: auto;
        }

        .title {
            font-size: 12px;
            font-weight: bold;
            margin-bottom: 5px;
        }
        .sub-title {
            font-size: 14px;
            font-weight: bold;
            text-align: center;
            margin-bottom: 5px;
            margin-top: 0px;
            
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
                size: 70mm auto;
                /* Width 80mm, height auto */

            }
        }
    </style>

    <div class="container">
        <div class="header">
            <div class="title">Z REPORT</div>
            {{-- <div class="date">{{ date('d-m-Y', strtotime($startDate)) }} to {{ date('d-m-Y', strtotime($endDate)) }}</div> --}}
        </div>

        <div class="divider"></div>

        <table class="summary-table">
            @foreach ($data as $row)
            <tr>
                <td>{{ $row['name'] }}</td>
                <td>{{ $row['value'] }}</td>
            </tr>
            @endforeach
        </table>

        <div class="sub-title">Net Sales </div>
        <div class="sub-title">{{ $totalNetSales }} </div>
        <br>
        <p style="text-align: center;font-weight:bold">Summary of Payment</p>
        <table class="summary-table">
            @foreach ($netSales as $row)
            <tr>
                <td>{{ $row['name'] }}</td>
                <td>{{ $row['value'] }}</td>
            </tr>
            @endforeach
        </table>

        <br>
        <div class="sub-title">Meun: DINE IN </div>
        <table class="summary-table">
            @foreach ($dineIn as $row)
            <tr>
                <td>{{ $row['name'] }}</td>
                <td>{{ $row['value'] }}</td>
            </tr>
            @endforeach
        </table>
        <div class="sub-title">NET TOTAL: {{ $totalDineInSales }}</div>


        <br>
        
        <div class="sub-title">Menu: ONLINE DELIVERY</div>
        <table class="summary-table">
            @foreach ($delivery as $row)
            <tr>
                <td>{{ $row['name'] }}</td>
                <td>{{ $row['value'] }}</td>
            </tr>
            @endforeach
        </table>
        <div class="sub-title">NET TOTAL: {{ $totalDeliverySales }}</div>
        <br>
        
        {{-- <div class="divider"></div>
        <h4 style="text-align: center">Delivery - {{ $totalTakeawaySales }}</h4>
        <table class="summary-table">
            @foreach ($takeaway as $row)
            <tr>
                <td>{{ $row['name'] }}</td>
                <td>{{ $row['value'] }}</td>
            </tr>
            @endforeach
        </table> --}}


        @foreach ($billerSales as $row)
        <h4 class="sub-title">{{ $row['name'] }}</h4>
        {{-- <h4 class="sub-title">{{ $row['name'].'-'.$row['grand_total']$row['grand_total'] }}</h4> --}}
         <table class="summary-table">
            <tr>
                <td>Grand Total</td>
                <td>{{ $row['grand_total'] }}</td>
            </tr>
            <tr>
                <td>VAT 5%</td>
                <td>{{ $row['tax_amount'] }}</td>
            </tr>
            <tr>
                <td>Discount</td>
                <td>{{ $row['discount_amount'] }}</td>
            </tr>
        </table>
        <div class="sub-title">NET TOTAL: {{ $row['grand_total'] }}</div>
        <br>
        @endforeach






        <div style="text-align: center; font-size: 9px; margin-top: 10px;">
            *** End of Report ***
        </div>
        <br>
        <hr>
    </div>
</body>

</html>
