<!DOCTYPE html>
<html lang="en" dir="ltr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ROCEEN Tax Invoice</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, Helvetica, 'Traditional Arabic', sans-serif;
        }

        body {
            width: 72mm;
            margin: 0 auto;
            padding: 3mm 0;
            background: #fff;
            color: #000;
            font-size: 10px;
            line-height: 1.35;
        }

        .container {
            width: 68mm;
            margin: 0 auto;
            padding: 6px 8px;
            border: 1px solid #000;
            border-radius: 3px;
            background: #fff;
        }

        .header {
            text-align: center;
        }

        .brand {
            font-size: 20px;
            font-weight: bold;
            color: #b8975e;          /* elegant gold */
            letter-spacing: 1.2px;
            margin: 2px 0 6px;
        }

        .store-name {
            font-size: 11px;
            font-weight: bold;
            margin: 2px 0;
        }

        .trn {
            font-size: 9.5px;
            margin: 4px 0 6px;
        }

        .divider {
            border-top: 1px dashed #444;
            margin: 6px 0;
        }

        .double-divider {
            border-top: 2px solid #000;
            margin: 8px 0;
        }

        .section-title {
            text-align: center;
            font-size: 11px;
            font-weight: bold;
            margin: 6px 0 4px;
        }

        .row {
            display: flex;
            justify-content: space-between;
            align-items: baseline;
            margin: 2.5px 0;
            font-size: 10px;
        }

        .label {
            font-weight: bold;
            flex: 0 0 58%;
        }

        .value {
            text-align: right;
            flex: 1;
            white-space: nowrap;
        }

        .items-section {
            margin: 6px 0 8px;
        }

        .item-row {
            display: flex;
            justify-content: space-between;
            padding: 3px 0;
            border-bottom: 1px dashed #ccc;
        }

        .item-name {
            flex: 1;
            padding-right: 6px;
            white-space: normal;
            word-break: break-word;
        }

        .item-amount {
            width: 70px;
            text-align: right;
            font-weight: 600;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            font-weight: bold;
            margin: 4px 0;
            font-size: 10.5px;
        }

        .total-due {
            font-size: 12px !important;
            border-top: 1px solid #000;
            padding-top: 4px;
            margin-top: 6px;
        }

        .thanks {
            text-align: center;
            font-size: 9.5px;
            margin: 12px 0 8px;
            line-height: 1.4;
            font-style: italic;
        }

        .policy {
            font-size: 8.8px;
            line-height: 1.3;
            text-align: justify;
            margin-top: 6px;
        }

        .arabic {
            font-family: 'Traditional Arabic', Arial, sans-serif;
            direction: rtl;
            text-align: right;
        }

        .center {
            text-align: center;
        }

        @media print {
            @page {
                size: 72mm auto;
                margin: 0;
            }
            body, .container {
                margin: 0;
                padding: 0;
                border: none !important;
            }
            .container {
                width: 72mm !important;
                padding: 4mm 3mm !important;
            }
        }
    </style>
</head>

<body>

    <div class="container">

        <div class="header">
            @if($company->logo)
                <img src="{{ asset('company/'.$company->logo) }}" alt="ROCEEN" style="max-width: 100%; height: auto; margin: 0 0 6px;">
            @else
                <div class="brand">ROCÈÈN</div>
            @endif

            <div class="store-name">ROCEEN - DALMA MALL</div>
            <div class="store-name arabic">رُوسِين - دلما مول</div>

            <div class="trn">TRN: 700-ملدلل دلمسيين رر</div>

            <div class="double-divider"></div>

            <div class="section-title">TAX INVOICE / فاتورة ضريبية</div>
            <div class="section-title">SALES / المبيعات</div>
        </div>

        <div class="row">
            <span class="label">RECEIPT# / رقم الإيصال :</span>
            <span class="value">{{ $order->invoice_no ?? '0000254' }}</span>
        </div>

        <div class="row">
            <span class="label">DATE / التاريخ :</span>
            <span class="value">{{ date('d/m/Y', strtotime($order->date ?? now())) }}</span>
        </div>

        <div class="row">
            <span class="label">SALES MAN / اسم الموظف :</span>
            <span class="value">Ahmed Saleh</span>
        </div>

        <div class="divider"></div>

        <div class="section-title">INVOICE DETAILS (AED) / تفاصيل الفاتورة</div>

        <div class="items-section">
            @foreach ($order->details ?? [] as $detail)
                <div class="item-row">
                    <span class="item-name">
                        ITEM {{ $loop->iteration }} / الصنف {{ $loop->iteration }} :
                        {{ $detail->productVariation->name ?? 'Item' }}
                    </span>
                    <span class="item-amount">{{ number_format($detail->grand_total ?? 0, 2) }}</span>
                </div>
            @endforeach
        </div>

        <div class="divider"></div>

        <div class="summary-row">
            <span class="label">TOTAL BEFORE VAT / الإجمالي قبل الضريبة :</span>
            <span class="value">{{ number_format($order->sub_total ?? 459.00, 2) }}</span>
        </div>

        <div class="summary-row">
            <span class="label">TOTAL VAT / ضريبة القيمة المضافة :</span>
            <span class="value">{{ number_format($order->tax_total ?? 22.95, 2) }}</span>
        </div>

        <div class="summary-row total-due">
            <span class="label">TOTAL AMOUNT DUE / المبلغ الإجمالي المستحق :</span>
            <span class="value">{{ number_format($order->grand_total ?? 481.95, 2) }}</span>
        </div>

        <div class="divider"></div>

        <div class="row">
            <span class="label">PAYMENT OPTION / طريقة الدفع :</span>
            <span class="value">CARD / بطاقة</span>
        </div>

        <div class="row" style="font-size: 9px; margin-top: -1px;">
            <span class="value">(CARD PAYMENT IF CARD / دفع بالبطاقة إذا كانت العملية بواسطة بطاقة)</span>
        </div>

        <div class="row">
            <span class="label">CARD NUMBER / رقم البطاقة :</span>
            <span class="value">*********4582</span>
        </div>

        <div class="row">
            <span class="label">DISCOUNT / الخصم :</span>
            <span class="value">0 %</span>
        </div>

        <div class="summary-row">
            <span class="label">TOTAL PAYMENT AFTER DISCOUNT / الإجمالي بعد الخصم :</span>
            <span class="value">{{ number_format($order->grand_total ?? 481.95, 2) }}</span>
        </div>

        <div class="double-divider"></div>

        <div class="thanks">
            THANK YOU FOR TRUSTING OUR BRAND<br>
            WE'RE ALWAYS LOOKING FOR YOUR Timeless Radiance
            <div class="arabic" style="margin-top: 4px;">
                شكرًا لثقتكم بعلامتنا التجارية،<br>نحن دائماً نسعى لإبراز إشراقتكم الدائمة.
            </div>
        </div>

        <div class="policy">
            REFUND IS PERMITTED WITHIN 7 DAYS & EXCHANGE WITHIN 14 DAYS OF PURCHASE.  
            FOR DISCOUNTED ITEMS, EXCHANGE IS ALLOWED ONLY WITHIN 5 DAYS, BUT REFUND IS NOT AVAILABLE FOR DISCOUNTED ITEMS.  
            NO EXCHANGE OR REFUND FOR ANY DAMAGED ITEM RESULTING FROM MISUSE.  
            ALL ITEMS INCLUDE VAT.
            <br><br>
            <span class="arabic">
                يُسمح باسترجاع المشتريات خلال 7 أيام، والاستبدال خلال 14 يومًا من تاريخ الشراء.  
                بالنسبة للبضاعة المخفضة، يُسمح بالاستبدال فقط خلال 5 أيام، ولا يُسمح بالاسترجاع.  
                لا يوجد استرجاع أو استبدال لأي منتج متضرر نتيجة سوء الاستخدام.  
                جميع الأسعار تشمل ضريبة القيمة المضافة.
            </span>
        </div>

    </div>

</body>
</html>
















