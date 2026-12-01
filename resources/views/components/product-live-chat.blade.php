@php
    $plcContext = \App\Models\ProductChat::resolveContextForUser(auth()->user());
    $plcCanChat = $plcContext !== null
        && ($plcContext['viewer_type'] === 'admin' || (int) $product->shop_id === (int) $plcContext['shop_id']);
@endphp

@if ($plcCanChat)
    @php
        $plcViewerType = $plcContext['viewer_type'];
        $plcShop = $product->shop;
        $plcOwner = $plcShop?->user;
        $plcRootShopId = generaleSetting('rootShop')?->id;
        $plcIsOwnRootShop = $plcRootShopId && (int) $product->shop_id === (int) $plcRootShopId;
        $plcInitialUnread = \App\Models\ProductChat::unreadCountForProduct($product, auth()->user());
        $plcAutoOpen = request()->boolean('open_chat') || $plcInitialUnread > 0;
        $plcIsOwnerOnline = (bool) ($plcOwner?->last_online && $plcOwner->last_online >= now());
        $plcInboxUrl = route('shop.customer.chat.index', ['tab' => 'product', 'product_id' => $product->id]);
    @endphp

    <!-- Floating Live Chat Launcher Button -->
    <button type="button" id="plc-launcher-btn"
        class="btn btn-primary shadow-lg d-flex align-items-center gap-2 rounded-pill px-3 py-2 {{ $plcAutoOpen ? 'd-none' : '' }}"
        title="{{ $plcViewerType === 'admin' ? __('Live Chat with Shop Owner') : __('Live Chat with Super Admin') }}">
        <i class="bi bi-chat-dots-fill fs-5"></i>
        <span class="fw-semibold d-none d-sm-inline">
            {{ $plcViewerType === 'admin' ? __('Chat with Owner') : __('Admin Chat') }}
        </span>
        <span id="plc-launcher-badge"
            class="badge bg-danger rounded-pill {{ $plcInitialUnread > 0 ? '' : 'd-none' }}">
            {{ $plcInitialUnread }}
        </span>
    </button>

    <!-- Floating Bottom-Right Live Chat Drawer -->
    <div id="plc-drawer" class="card shadow-lg border-0 {{ $plcAutoOpen ? '' : 'd-none' }}"
        aria-live="polite">
        <!-- Drawer Header -->
        <div class="plc-header text-white p-3 d-flex align-items-center justify-content-between gap-2">
            <div class="d-flex align-items-center gap-2 min-w-0">
                <img id="plc-peer-avatar"
                    src="{{ $plcViewerType === 'admin' ? ($plcOwner?->thumbnail ?? $plcShop?->logo ?? asset('default/profile.jpg')) : asset('default/profile.jpg') }}"
                    alt="avatar" class="rounded-circle border border-white flex-shrink-0"
                    width="38" height="38" style="object-fit: cover;">
                <div class="min-w-0">
                    <div class="d-flex align-items-center gap-1 flex-wrap">
                        <span id="plc-peer-name" class="fw-semibold text-truncate" style="max-width: 185px;">
                            @if ($plcViewerType === 'admin')
                                {{ $plcOwner?->name ?? __('Shop Owner') }}
                            @else
                                {{ __('Super Admin') }}
                            @endif
                        </span>
                        @if ($plcIsOwnRootShop)
                            <span class="badge bg-warning text-dark" style="font-size: 10px;">
                                {{ __('Self / Root Shop') }}
                            </span>
                        @endif
                    </div>
                    <div class="d-flex align-items-center gap-2 small opacity-90" style="font-size: 11px;">
                        @if ($plcViewerType === 'admin')
                            <span class="text-truncate" style="max-width: 130px;">{{ $plcShop?->name }}</span>
                            <span>•</span>
                            <span id="plc-peer-status" class="d-inline-flex align-items-center gap-1">
                                <span class="plc-status-dot {{ $plcIsOwnerOnline ? 'bg-success' : 'bg-secondary' }}"></span>
                                {{ $plcIsOwnerOnline ? __('Online') : __('Offline') }}
                            </span>
                        @else
                            <span>{{ __('Product Inquiry Thread') }}</span>
                        @endif
                    </div>
                </div>
            </div>
            <div class="d-flex align-items-center gap-1 flex-shrink-0">
                <a href="{{ $plcInboxUrl }}" class="btn btn-sm btn-link text-white p-1"
                    title="{{ __('Open in Conversations Inbox') }}">
                    <i class="bi bi-box-arrow-up-right"></i>
                </a>
                <button type="button" id="plc-close-btn" class="btn btn-sm btn-link text-white p-1"
                    title="{{ __('Minimize chat') }}">
                    <i class="bi bi-dash-lg fs-5"></i>
                </button>
            </div>
        </div>

        <!-- Pinned Product Summary Card -->
        <div class="plc-product-pin px-3 py-2 border-bottom bg-light d-flex align-items-center gap-2">
            <img src="{{ $product->thumbnail }}" alt="{{ $product->name }}"
                class="rounded border flex-shrink-0" width="42" height="42" style="object-fit: cover;">
            <div class="min-w-0 flex-grow-1">
                <div class="fw-semibold text-dark text-truncate" style="font-size: 13px;" title="{{ $product->name }}">
                    {{ $product->name }}
                </div>
                <div class="d-flex align-items-center gap-2 text-muted" style="font-size: 11px;">
                    <strong class="text-primary">
                        {{ showCurrency($product->discount_price > 0 ? $product->discount_price : $product->price) }}
                    </strong>
                    @if ($product->discount_price > 0)
                        <del>{{ showCurrency($product->price) }}</del>
                    @endif
                    <span>•</span>
                    <span>{{ __('Stock') }}: {{ $product->quantity }}</span>
                </div>
            </div>
        </div>

        <!-- Messages Feed -->
        <div id="plc-messages" class="flex-grow-1 overflow-auto p-3 bg-white">
            <div id="plc-loader" class="text-center py-4 d-none">
                <div class="spinner-border spinner-border-sm text-primary" role="status"></div>
            </div>
            <div id="plc-empty" class="text-center text-muted py-5 d-none">
                <i class="bi bi-chat-square-text fs-2 d-block mb-2 opacity-50"></i>
                <div class="fw-semibold small">{{ __('No messages yet') }}</div>
                <div style="font-size: 12px;">
                    {{ $plcViewerType === 'admin'
                        ? __('Start a direct conversation with the shop owner about this product.')
                        : __('Messages from Super Admin about this product will appear here.') }}
                </div>
            </div>
            <div id="plc-message-list"></div>
        </div>

        <!-- Selected Attachment Preview -->
        <div id="plc-attachment-preview" class="px-3 py-2 border-top bg-light d-none">
            <div class="d-flex align-items-center justify-content-between gap-2 small">
                <div class="d-flex align-items-center gap-2 min-w-0">
                    <i class="bi bi-paperclip text-primary"></i>
                    <span id="plc-attachment-name" class="text-truncate fw-medium"></span>
                </div>
                <button type="button" id="plc-attachment-clear" class="btn btn-sm btn-link text-danger p-0"
                    title="{{ __('Remove attachment') }}">
                    <i class="bi bi-x-circle-fill"></i>
                </button>
            </div>
        </div>

        <!-- Composer -->
        <form id="plc-form" class="p-2 border-top bg-white no-submit-loader" enctype="multipart/form-data">
            <div class="d-flex align-items-end gap-2">
                <input type="file" id="plc-file-input" name="attachment" class="d-none"
                    accept=".jpg,.jpeg,.png,.gif,.webp,.pdf,.doc,.docx,.xls,.xlsx,.txt,.zip">
                <button type="button" id="plc-attach-btn"
                    class="btn btn-light border rounded-circle flex-shrink-0"
                    style="width: 38px; height: 38px;" title="{{ __('Attach image or file') }}">
                    <i class="bi bi-paperclip"></i>
                </button>
                <textarea id="plc-input" name="message" rows="1" class="form-control"
                    placeholder="{{ __('Write a message about this product...') }}"
                    style="resize: none; min-height: 38px; max-height: 96px; overflow-y: hidden;"></textarea>
                <button type="submit" id="plc-send-btn"
                    class="btn btn-primary rounded-circle flex-shrink-0 d-flex align-items-center justify-content-center"
                    style="width: 38px; height: 38px;" title="{{ __('Send message') }}">
                    <i class="bi bi-send-fill"></i>
                </button>
            </div>
        </form>
    </div>

    @push('css')
        <style>
            #plc-launcher-btn {
                position: fixed;
                right: 24px;
                bottom: 24px;
                z-index: 1055;
            }

            #plc-drawer {
                position: fixed;
                right: 24px;
                bottom: 24px;
                width: 400px;
                max-width: calc(100vw - 24px);
                height: 550px;
                max-height: calc(100vh - 90px);
                z-index: 1055;
                display: flex;
                flex-direction: column;
                border-radius: 16px;
                overflow: hidden;
            }

            #plc-drawer .plc-header {
                background: linear-gradient(135deg, var(--theme-color, #EE456B), #2b2d42);
            }

            .plc-status-dot {
                display: inline-block;
                width: 8px;
                height: 8px;
                border-radius: 50%;
            }

            .plc-bubble {
                max-width: 82%;
                border-radius: 12px;
                padding: 8px 12px;
                font-size: 13px;
                line-height: 1.45;
                word-break: break-word;
            }

            .plc-bubble-mine {
                background-color: var(--theme-color, #EE456B);
                color: #ffffff;
                border-bottom-right-radius: 4px;
            }

            .plc-bubble-mine a {
                color: #ffffff;
                text-decoration: underline;
            }

            .plc-bubble-theirs {
                background-color: #f1f3f5;
                color: #212529;
                border-bottom-left-radius: 4px;
            }
        </style>
    @endpush

    @push('scripts')
        <script>
            (function() {
                const productId = {{ (int) $product->id }};
                const shopId = {{ (int) $product->shop_id }};
                const viewerType = @json($plcViewerType);
                const showUrl = @json(route('product-chats.show', $product->id));
                const storeUrl = @json(route('product-chats.store', $product->id));
                const csrfToken = @json(csrf_token());
                const autoOpenOnLoad = @json($plcAutoOpen);

                const $drawer = $('#plc-drawer');
                const $launcher = $('#plc-launcher-btn');
                const $launcherBadge = $('#plc-launcher-badge');
                const $headerBadge = $('#plc-header-unread-badge');
                const $messagesBox = $('#plc-messages');
                const $messageList = $('#plc-message-list');
                const $emptyState = $('#plc-empty');
                const $loader = $('#plc-loader');
                const $input = $('#plc-input');
                const $fileInput = $('#plc-file-input');
                const $attachPreview = $('#plc-attachment-preview');
                const $attachName = $('#plc-attachment-name');
                const $sendBtn = $('#plc-send-btn');

                let isOpen = autoOpenOnLoad;
                let lastMessageId = 0;
                let renderedIds = new Set();
                let isSending = false;
                let isFetching = false;
                let pollTimer = null;

                function escapeHtml(text) {
                    return $('<div>').text(text || '').html();
                }

                function linkifySafe(text) {
                    const escaped = escapeHtml(text);
                    const urlRegex = /(\bhttps?:\/\/[^\s<]+)/g;
                    return escaped.replace(urlRegex, function(url) {
                        return `<a href="${url}" target="_blank" rel="noopener noreferrer">${url}</a>`;
                    }).replace(/\n/g, '<br>');
                }

                function formatMsgTime(isoStr) {
                    if (!isoStr) return '';
                    const d = new Date(isoStr);
                    return d.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' }) +
                        ', ' + d.toLocaleDateString([], { day: '2-digit', month: 'short' });
                }

                function updateBadges(count) {
                    const c = parseInt(count || 0, 10);
                    [$launcherBadge, $headerBadge].forEach($b => {
                        if (!$b || !$b.length) return;
                        if (c > 0 && !isOpen) {
                            $b.text(c > 99 ? '99+' : c).removeClass('d-none');
                        } else {
                            $b.addClass('d-none');
                        }
                    });
                }

                function buildMessageHtml(msg) {
                    const isMine = !!msg.is_mine;
                    const alignClass = isMine ? 'justify-content-end' : 'justify-content-start';
                    const bubbleClass = isMine ? 'plc-bubble-mine' : 'plc-bubble-theirs';
                    const metaAlign = isMine ? 'text-end' : 'text-start';

                    let attachmentHtml = '';
                    if (msg.attachment) {
                        if (msg.attachment.is_image) {
                            attachmentHtml = `
                                <div class="mt-1 mb-1">
                                    <a href="${escapeHtml(msg.attachment.url)}" target="_blank" rel="noopener noreferrer">
                                        <img src="${escapeHtml(msg.attachment.url)}" alt="${escapeHtml(msg.attachment.name)}"
                                            class="img-fluid rounded border" style="max-height: 170px; object-fit: cover;">
                                    </a>
                                </div>`;
                        } else {
                            attachmentHtml = `
                                <div class="mt-1 mb-1">
                                    <a href="${escapeHtml(msg.attachment.url)}" target="_blank" rel="noopener noreferrer"
                                        class="d-inline-flex align-items-center gap-1 px-2 py-1 rounded border ${isMine ? 'border-light text-white' : 'bg-white text-dark'} text-decoration-none small">
                                        <i class="bi bi-file-earmark-arrow-down"></i>
                                        <span class="text-truncate" style="max-width: 190px;">${escapeHtml(msg.attachment.name)}</span>
                                    </a>
                                </div>`;
                        }
                    }

                    const textHtml = msg.message ? `<div>${linkifySafe(msg.message)}</div>` : '';
                    const seenHtml = isMine
                        ? `<span class="plc-seen-indicator ms-1" data-seen-for="${msg.id}" title="${msg.is_seen ? 'Seen' : 'Sent'}">
                               <i class="bi ${msg.is_seen ? 'bi-check2-all text-primary' : 'bi-check2 text-muted'}"></i>
                           </span>`
                        : '';

                    const senderBadge = !isMine
                        ? `<div class="fw-semibold text-muted mb-1" style="font-size: 11px;">
                               ${escapeHtml(msg.sender_name)} · <span>${escapeHtml(msg.sender_role_label)}</span>
                           </div>`
                        : '';

                    return `
                        <div class="mb-3 plc-msg-row" data-msg-id="${msg.id}">
                            <div class="d-flex ${alignClass} align-items-end gap-2">
                                ${!isMine ? `<img src="${escapeHtml(msg.sender_avatar)}" class="rounded-circle border flex-shrink-0" width="28" height="28" style="object-fit: cover;">` : ''}
                                <div class="plc-bubble ${bubbleClass}">
                                    ${senderBadge}
                                    ${textHtml}
                                    ${attachmentHtml}
                                </div>
                            </div>
                            <div class="${metaAlign} text-muted mt-1 ${isMine ? 'me-1' : 'ms-4 ps-2'}" style="font-size: 10px;">
                                ${formatMsgTime(msg.created_at)}
                                ${seenHtml}
                            </div>
                        </div>
                    `;
                }

                function appendMessages(messages, scroll = true) {
                    let appended = false;
                    messages.forEach(msg => {
                        if (!renderedIds.has(msg.id)) {
                            renderedIds.add(msg.id);
                            $messageList.append(buildMessageHtml(msg));
                            appended = true;
                        }
                        if (msg.id > lastMessageId) {
                            lastMessageId = msg.id;
                        }
                    });

                    if (renderedIds.size > 0) {
                        $emptyState.addClass('d-none');
                    } else {
                        $emptyState.removeClass('d-none');
                    }

                    if (appended && scroll) {
                        $messagesBox.scrollTop($messagesBox[0].scrollHeight);
                    }
                }

                function updateSeenMarkers(seenIds) {
                    if (!Array.isArray(seenIds)) return;
                    seenIds.forEach(id => {
                        const $el = $(`[data-seen-for="${id}"]`);
                        if ($el.length) {
                            $el.attr('title', 'Seen').html('<i class="bi bi-check2-all text-primary"></i>');
                        }
                    });
                }

                function fetchMessages(incremental = false) {
                    if (isFetching) return;
                    isFetching = true;

                    if (!incremental && renderedIds.size === 0) {
                        $loader.removeClass('d-none');
                    }

                    $.ajax({
                        url: showUrl,
                        method: 'GET',
                        data: incremental && lastMessageId > 0 ? { after_id: lastMessageId } : {},
                        dataType: 'json',
                        success: function(res) {
                            const data = res.data || {};
                            const msgs = data.messages || [];
                            const wasAtBottom = ($messagesBox[0].scrollHeight - $messagesBox.scrollTop() - $messagesBox.outerHeight()) < 80;
                            appendMessages(msgs, !incremental || wasAtBottom);
                            updateSeenMarkers(data.seen_message_ids || []);
                            updateBadges(0);
                            if (typeof window.fetchProductChatUnreadCount === 'function') {
                                window.fetchProductChatUnreadCount();
                            }
                        },
                        complete: function() {
                            $loader.addClass('d-none');
                            isFetching = false;
                        }
                    });
                }

                function openDrawer() {
                    isOpen = true;
                    $drawer.removeClass('d-none');
                    $launcher.addClass('d-none');
                    updateBadges(0);
                    fetchMessages(false);
                    startPolling();
                    setTimeout(() => $input.trigger('focus'), 120);
                }

                function closeDrawer() {
                    isOpen = false;
                    $drawer.addClass('d-none');
                    $launcher.removeClass('d-none');
                    startPolling();
                }

                function startPolling() {
                    if (pollTimer) {
                        clearInterval(pollTimer);
                    }
                    if (isOpen) {
                        pollTimer = setInterval(() => fetchMessages(true), 2500);
                    } else {
                        pollTimer = setInterval(() => {
                            $.getJSON(@json(route('product-chats.unread')), function(res) {
                                // Refresh global sidebar badge when closed; local product unread checked if needed.
                                if (typeof window.updateProductChatSidebarBadge === 'function') {
                                    window.updateProductChatSidebarBadge(res.data?.unread_count || 0);
                                }
                            });
                        }, 6000);
                    }
                }

                function initPusherIfConfigured() {
                    if (typeof pusher === 'undefined' || !pusher || !pusher.key) {
                        return;
                    }
                    try {
                        const ch = pusher.subscribe(`product_chat_${productId}_${shopId}`);
                        ch.bind('product-chat-message', function(data) {
                            const msg = viewerType === 'admin' ? data.message_admin : data.message_shop;
                            if (!msg) return;
                            if (isOpen) {
                                appendMessages([msg], true);
                                // Acknowledge read by pulling latest if incoming
                                if (!msg.is_mine) {
                                    fetchMessages(true);
                                }
                            } else if (!msg.is_mine) {
                                const current = parseInt($launcherBadge.text() || '0', 10) || 0;
                                updateBadges(current + 1);
                            }
                        });
                    } catch (e) {
                        // Polling fallback handles updates automatically.
                    }
                }

                // UI Events
                $launcher.on('click', openDrawer);
                $('#plc-close-btn').on('click', closeDrawer);
                $(document).on('click', '.plc-open-trigger', function() {
                    openDrawer();
                });

                $input.on('input', function() {
                    this.style.height = 'auto';
                    const nextH = Math.min(this.scrollHeight, 96);
                    this.style.height = nextH + 'px';
                    this.style.overflowY = this.scrollHeight > 96 ? 'auto' : 'hidden';
                });

                $input.on('keydown', function(e) {
                    if (e.key === 'Enter' && !e.shiftKey) {
                        e.preventDefault();
                        $('#plc-form').trigger('submit');
                    }
                });

                $('#plc-attach-btn').on('click', () => $fileInput.trigger('click'));

                $fileInput.on('change', function() {
                    const file = this.files && this.files[0];
                    if (file) {
                        $attachName.text(file.name);
                        $attachPreview.removeClass('d-none');
                    } else {
                        $attachPreview.addClass('d-none');
                    }
                });

                $('#plc-attachment-clear').on('click', function() {
                    $fileInput.val('');
                    $attachPreview.addClass('d-none');
                });

                $('#plc-form').on('submit', function(e) {
                    e.preventDefault();
                    if (isSending) return;

                    const text = ($input.val() || '').trim();
                    const file = $fileInput[0].files && $fileInput[0].files[0];
                    if (!text && !file) {
                        return;
                    }

                    const formData = new FormData();
                    if (text) formData.append('message', text);
                    if (file) formData.append('attachment', file);

                    isSending = true;
                    $sendBtn.prop('disabled', true).html('<span class="spinner-border spinner-border-sm" role="status"></span>');

                    $.ajax({
                        url: storeUrl,
                        method: 'POST',
                        headers: { 'X-CSRF-TOKEN': csrfToken },
                        data: formData,
                        processData: false,
                        contentType: false,
                        dataType: 'json',
                        success: function(res) {
                            const msg = res.data?.message;
                            if (msg) {
                                appendMessages([msg], true);
                            }
                            $input.val('').css({ height: 'auto', overflowY: 'hidden' });
                            $fileInput.val('');
                            $attachPreview.addClass('d-none');
                        },
                        error: function(xhr) {
                            const errMsg = xhr.responseJSON?.message || 'Failed to send message';
                            if (typeof toastr !== 'undefined') {
                                toastr.error(errMsg);
                            } else {
                                alert(errMsg);
                            }
                        },
                        complete: function() {
                            isSending = false;
                            $sendBtn.prop('disabled', false).html('<i class="bi bi-send-fill"></i>');
                            $input.trigger('focus');
                        }
                    });
                });

                $(document).ready(function() {
                    initPusherIfConfigured();
                    if (isOpen) {
                        fetchMessages(false);
                    }
                    startPolling();
                });

                $(window).on('beforeunload', function() {
                    if (pollTimer) clearInterval(pollTimer);
                });
            })();
        </script>
    @endpush
@endif
