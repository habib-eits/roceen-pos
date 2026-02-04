<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Tax Invoice</title>

    <link rel="stylesheet" href="{{ asset('assets/css/print-invoice.css') }}">

</head>

<body>
    <div class="receipt-container">

        {{-- HEADER --}}
        <div class="header">
            @if ($company->logo)
                <img src="{{ asset('company/' . $company->logo) }}" alt="Logo">
            @else
                <div class="store-name">{{ $company->name }}</div> 
            @endif

            <div class="store-name">ROCEEN - DALMA MALL</div>
            <div class="invoice-title">TAX INVOICE</div>
        </div>

        {{-- HEADER INFO --}}
        <div class="header-row">
            <div class="en">RECEIPT # {{ $order->invoice_no }}</div>
            <div class="ar">رقم الإيصال</div>
        </div>

        <div class="header-row">
            <div class="en">DATE: {{ date('d/m/Y', strtotime($order->date)) }}</div>
            <div class="ar">{{ date('d/m/Y', strtotime($order->date)) }}</div>
        </div>

        <div class="header-row">
            <div class="en">SALES MAN / {{ Auth::user()->name ?? '-' }}</div>
            <div class="ar">اسم الموظف</div>
        </div>

        <div class="header-row" style="font-weight:bold;">
            <div class="en inline-icon">
                INVOICE DETAILS
                {{-- <img src="{{ asset('assets/images/logo/currency-logo.png') }}"> --}}
            </div>
            <div class="ar">تفاصيل الفاتورة</div>
        </div>

        <div class="divider"></div>

        {{-- ITEMS --}}
        @foreach ($order->details as $detail)
            <div class="invoice-row">
                <div class="col-desc">
                    {{ $detail->productVariation->name }} - {{ $detail->productVariation->ar_name }}
                </div>

                <div class="col-amount">
                    <span class="amount-wrap">
                        <img src="{{ asset('assets/images/logo/currency-logo.png') }}" alt="AED">
                        <span class="amount-text">{{ number_format($detail->grand_total, 2) }}</span>
                    </span>
                </div>

                <div class="col-urdu">
                    الصنف {{ number_format($detail->grand_total, 2) }}
                </div>
            </div>
        @endforeach

        {{-- TOTALS --}}
        <div class="totals-section">
            <div class="invoice-row">
                <div class="col-desc">TOTAL BEFORE VAT:</div>
                <div class="col-amount">
                    <span class="amount-wrap">
                        <img src="{{ asset('assets/images/logo/currency-logo.png') }}" alt="AED">
                        <span
                            class="amount-text">{{ number_format($order->subtotal ?? $order->grand_total / 1.05, 2) }}</span>
                    </span>
                </div>
                <div class="col-urdu">الإجمالي قبل الضريبة</div>
            </div>

            <div class="invoice-row">
                <div class="col-desc">TOTAL VAT:</div>
                <div class="col-amount">
                    <span class="amount-wrap">
                        <img src="{{ asset('assets/images/logo/currency-logo.png') }}" alt="AED">
                        <span
                            class="amount-text">{{ number_format($order->vat_amount ?? $order->grand_total - $order->grand_total / 1.05, 2) }}</span>
                    </span>
                </div>
                <div class="col-urdu">ضريبة القيمة المضافة</div>
            </div>

            <div class="invoice-row" style="font-weight:bold;">
                <div class="col-desc">TOTAL AMOUNT DUE:</div>
                <div class="col-amount">
                    <span class="amount-wrap">
                        <img src="{{ asset('assets/images/logo/currency-logo.png') }}" alt="AED">
                        <span class="amount-text">{{ number_format($order->grand_total, 2) }}</span>
                    </span>
                </div>

                <div class="col-urdu">الإجمالي بعد الضريبة</div>
            </div>
        </div>

        <div class="divider"></div>

        {{-- PAYMENT --}}
        <div class="payment-section">
            <div class="invoice-row payment-title">
                <div class="col-desc">PAYMENT OPTION / CARD</div>
                <div class="col-urdu">طريقة الدفع: بطاقة</div>
            </div>

            <div class="invoice-row">
                <div class="col-desc">CARD NUMBER: **** **** **** 4582</div>
                <div class="col-urdu">رقم البطاقة: **** **** **** 4582</div>
            </div>
        </div>

        {{-- FOOTER --}}
        <div class="footer">
            {{-- <strong>THANK YOU FOR TRUSTING OUR BRAND</strong> --}}

            <div class="policy">
                REFUND IS PERMITTED WITHIN 7 DAYS & EXCHANGE WITHIN 14 DAYS OF PURCHASE.
                FOR DISCOUNTED ITEMS, EXCHANGE IS ALLOWED ONLY WITHIN 5 DAYS, BUT REFUND IS NOT AVAILABLE FOR DISCOUNTED
                ITEMS.
                NO EXCHANGE OR REFUND FOR ANY DAMAGED ITEM RESULTING FROM MISUSE. ALL ITEMS INCLUDE VAT.
            </div>

            <div class="policy ar">
                يُسمح باسترجاع المشتريات خلال 7 أيام، والاستبدال خلال 14 يومًا من تاريخ الشراء.
                بالنسبة للبضاعة المخفضة، يُسمح بالاستبدال فقط خلال 5 أيام، ولا يُسمح بالاسترجاع.
                لا يوجد استرجاع أو استبدال لأي منتج متضرر نتيجة سوء الاستخدام.
                جميع الأسعار تشمل ضريبة القيمة المضافة.
            </div>
            <strong>{!! $company->invoice_footer_note ?? '' !!}</strong>
        </div>

    </div>
</body>

</html>
