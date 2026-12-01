@php
    $plcBtnContext = \App\Models\ProductChat::resolveContextForUser(auth()->user());
    $plcBtnCanChat = $plcBtnContext !== null
        && ($plcBtnContext['viewer_type'] === 'admin' || (int) $product->shop_id === (int) $plcBtnContext['shop_id']);
@endphp

@if ($plcBtnCanChat)
    @php
        $plcBtnViewerType = $plcBtnContext['viewer_type'];
        $plcBtnUnread = \App\Models\ProductChat::unreadCountForProduct($product, auth()->user());
    @endphp
    <button type="button" id="productLiveChatHeaderBtn"
        class="btn btn-primary d-inline-flex align-items-center gap-2 plc-open-trigger">
        <i class="bi bi-chat-dots-fill"></i>
        <span>
            {{ $plcBtnViewerType === 'admin' ? __('Live Chat with Owner') : __('Live Chat with Super Admin') }}
        </span>
        <span id="plc-header-unread-badge"
            class="badge bg-danger rounded-pill {{ $plcBtnUnread > 0 ? '' : 'd-none' }}">
            {{ $plcBtnUnread }}
        </span>
    </button>
@endif
