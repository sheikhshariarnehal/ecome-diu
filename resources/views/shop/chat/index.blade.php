@extends('layouts.app')

@section('header-title', __('Chats'))

@section('content')

    <style>
        #user-chat-wrapper {
            height: calc(100vh - 160px);
        }

        .chat-side-li-style {
            transition: background-color 0.2s ease-in-out;
        }

        .chat-side-li-style:hover {
            background: #E5E5EA !important;
        }

        .chat-side-ul li.active {
            background: #FFF0F2 !important;
            color: #DD3445;
        }


        .new-message-dot {
            display: inline-block;
            width: 8px;
            height: 8px;
            background-color: red;
            border-radius: 50%;
        }

        aside {
            width: 34% !important;
        }

        #chat-area {
            width: 65% !important;
        }

        @media (max-width: 1400px) {
            #chat-item-li {
                padding: 6px 8px !important;
                flex-direction: column !important;
                flex-direction: column-reverse !important;
                gap: 4px !important;

            }
        }

        @media (max-width: 992px) {
            #user-chat-wrapper {
                height: 100%;
            }

            #chat-messages {
                height: calc(100vh - 200px);
            }

            aside {
                height: calc(100vh - 100px);
                width: 100% !important;
            }

            #chat-area {
                width: 100% !important;
            }

            #chat-item-li .user-name {
                font-size: 12px;
            }

            #chat-item-li .user-last-message {
                font-size: 10px;
            }
        }

        @media (max-width: 576px) {
            #chat-item-li {
                padding: 4px 8px !important;
                display: block !important;
            }

            #chat-item-li {
                display: block;
            }

            #chat-item-li .user-name {
                font-size: 10px;
            }

            #chat-item-li .user-last-message {
                font-size: 8px;
            }
        }
    </style>

    @php
        $pcContext = \App\Models\ProductChat::resolveContextForUser(auth()->user());
        $pcInitialTab = (request('tab') === 'product' || request()->filled('product_id')) ? 'product' : 'customer';
        $pcInitialProductId = (int) request('product_id', 0);
    @endphp

    <div class="d-flex align-items-center justify-content-between flex-wrap gap-2 px-2 mb-2">
        <ul class="nav nav-pills gap-2" id="chatModeTabs" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link {{ $pcInitialTab === 'customer' ? 'active' : '' }} d-flex align-items-center gap-2"
                    id="tab-customer-chats" data-bs-toggle="pill" data-bs-target="#pane-customer-chats" type="button"
                    role="tab">
                    <i class="bi bi-people-fill"></i>
                    <span>{{ __('Customer Chats') }}</span>
                    <span id="customer-tab-unread-badge" class="badge bg-danger rounded-pill d-none">0</span>
                </button>
            </li>
            @if ($pcContext)
                <li class="nav-item" role="presentation">
                    <button class="nav-link {{ $pcInitialTab === 'product' ? 'active' : '' }} d-flex align-items-center gap-2"
                        id="tab-product-chats" data-bs-toggle="pill" data-bs-target="#pane-product-chats" type="button"
                        role="tab">
                        <i class="bi bi-box-seam-fill"></i>
                        <span>{{ __('Product Chats') }}</span>
                        <span id="product-tab-unread-badge" class="badge bg-danger rounded-pill d-none">0</span>
                    </button>
                </li>
            @endif
        </ul>
    </div>

    <div class="tab-content">
        <div class="tab-pane fade {{ $pcInitialTab === 'customer' ? 'show active' : '' }}" id="pane-customer-chats" role="tabpanel">
            <div id="user-chat-wrapper" class="d-flex flex-column mb-2">
        <!-- Body -->
        <div class="flex-grow-1 overflow-hidden p-2">
            <div class="d-flex flex-column flex-lg-row h-100 bg-white p-2 rounded-4 overflow-hidden gap-3">
                <!-- Sidebar -->
                <aside class="border-end bg-light p-2 p-lg-2 rounded-4 overflow-auto">
                    <div class="bg-white rounded-4 h-100 overflow-auto">
                        <!-- Search -->
                        <h5 class="ps-2 ps-md-3 pt-2 pt-md-3 m-0">{{ __('Customer List') }}</h5>
                        <div class="border-bottom p-2 p-md-3 position-relative">
                            <input type="text" class="form-control ps-5" placeholder="Search User" id="search">
                            <img src="{{ asset('assets/icons/shop-chat/search.svg') }}" alt="search"
                                class="position-absolute top-50 start-5 translate-middle-y ms-3"
                                style="width: 20px; height: 20px;">
                        </div>
                        <!-- users List -->
                        <ul class="list-unstyled m-0 p-2 chat-side-ul">
                            <!-- Example Seller Item -->
                            <li class="chat-user-item d-flex justify-content-between align-items-start p-3 mb-2 rounded bg-white chat-side-li-style active"
                                style="cursor: pointer;">
                                <div class="d-flex align-items-center gap-2">
                                    <img src="{{ asset('default/default.jpg') }}" class="rounded-circle border"
                                        width="40" height="40" />
                                    <div>
                                        <div class="fw-bold">{{ __('No Users Found') }}</div>
                                        <small class="text-muted">{{ __('No Messages') }}</small>
                                    </div>
                                </div>
                                <small class="text-muted">{{ __('0 min ago') }}</small>
                            </li>
                            <!-- Repeat as needed -->
                        </ul>
                    </div>
                </aside>

                <!-- Chat Area -->
                <div id="chat-area" class="d-flex flex-column rounded-4 bg-light p-2 flex-grow-1">
                    <div class="bg-white rounded-4 shadow d-flex flex-column flex-grow-1 overflow-hidden">
                        <!-- Chat Header -->
                        <div class="bg-dark text-white px-4 py-3 d-flex justify-content-between align-items-center">
                            <div class="d-flex align-items-center gap-2">
                                <img id="chat-logo" src="{{ asset('default/default.jpg') }}" class="rounded-circle"
                                    width="40" height="40">
                                <div>
                                    <div class="fw-semibold" id="chat-name">{{ __('No Users') }}</div>
                                    <small id="chat-status"></small>
                                </div>
                            </div>
                        </div>

                        <!-- Chat Messages -->
                        <div id="chat-messages" class="flex-grow-1 overflow-auto p-4">
                            <div id="chat-loader"
                                class="text-center d-flex justify-content-center align-items-center h-100 d-none">
                                <div class="spinner-border text-danger" role="status"></div>
                            </div>
                            <!-- User Message -->
                            <div class="d-flex flex-column align-items-center justify-content-center gap-2 mb-3"
                                style="height: calc(100% - 80px);">
                                <img src="{{ asset('default/default.jpg') }}" class="rounded-circle" width="40"
                                    height="40">
                                <div class="text-muted text-center">
                                    <p class="fw-bold">{{ __('No User Found') }}</p>
                                    <p class="small">{{ __('Please select a user to see their messages') }}</p>
                                </div>
                            </div>
                        </div>

                        <!-- Divider -->
                        <hr class="mx-auto w-75">

                        <!-- Input Box -->
                        @hasPermission('admin.conversation.sendMessageAdmin')
                            <form id="chat-form">
                                <div id="chat-input-box" class="d-none d-flex align-items-center gap-2 p-3">
                                    <div class="border rounded-4 w-100 d-flex align-items-start gap-2 py-1">
                                        <textarea rows="1" id="chat-input" type="text" class="border-0 px-4 py-2 w-75 flex-grow-1"
                                            placeholder="Type a message" name="message"
                                            style="word-break: break-all; overflow-y: auto; resize: none; outline: none !important;"></textarea>
                                        <button class="btn" type="button" onclick="handleSubmit()">
                                            <img src="{{ asset('assets/icons/shop-chat/sent-chat.svg') }}" class="img-fluid"
                                                width="24" height="24">
                                        </button>
                                    </div>
                                </div>
                            </form>
                        @endhasPermission
                    </div>
                </div>
            </div>
        </div>
    </div>
        </div>

        @if ($pcContext)
            <div class="tab-pane fade {{ $pcInitialTab === 'product' ? 'show active' : '' }}" id="pane-product-chats" role="tabpanel">
                <div id="pc-inbox-wrapper" class="d-flex flex-column mb-2" style="height: calc(100vh - 205px);">
                    <div class="flex-grow-1 overflow-hidden p-2">
                        <div class="d-flex flex-column flex-lg-row h-100 bg-white p-2 rounded-4 overflow-hidden gap-3">
                            <!-- Product Thread Sidebar -->
                            <aside class="border-end bg-light p-2 rounded-4 overflow-auto">
                                <div class="bg-white rounded-4 h-100 overflow-auto">
                                    <h5 class="ps-3 pt-3 m-0">
                                        {{ $pcContext['viewer_type'] === 'admin' ? __('Product Threads (All Shops)') : __('Product Inquiries') }}
                                    </h5>
                                    <div class="border-bottom p-3 position-relative">
                                        <input type="text" class="form-control ps-5" placeholder="{{ __('Search product or shop...') }}" id="pc-search">
                                        <img src="{{ asset('assets/icons/shop-chat/search.svg') }}" alt="search"
                                            class="position-absolute top-50 start-5 translate-middle-y ms-3"
                                            style="width: 20px; height: 20px;">
                                    </div>
                                    <ul class="list-unstyled m-0 p-2" id="pc-thread-list">
                                        <li class="p-3 text-center text-muted small">{{ __('Loading product conversations...') }}</li>
                                    </ul>
                                </div>
                            </aside>

                            <!-- Product Chat Area -->
                            <div id="pc-chat-area" class="d-flex flex-column rounded-4 bg-light p-2 flex-grow-1">
                                <div class="bg-white rounded-4 shadow d-flex flex-column flex-grow-1 overflow-hidden">
                                    <!-- Header -->
                                    <div class="bg-dark text-white px-4 py-3 d-flex justify-content-between align-items-center gap-2 flex-wrap">
                                        <div class="d-flex align-items-center gap-2">
                                            <img id="pc-header-avatar" src="{{ asset('default/default.jpg') }}" class="rounded-circle"
                                                width="40" height="40" style="object-fit: cover;">
                                            <div>
                                                <div class="d-flex align-items-center gap-2">
                                                    <span class="fw-semibold" id="pc-header-name">{{ __('Select a product conversation') }}</span>
                                                    <span id="pc-header-self-badge" class="badge bg-warning text-dark d-none" style="font-size: 10px;">
                                                        {{ __('Self / Root Shop') }}
                                                    </span>
                                                </div>
                                                <small id="pc-header-sub" class="text-light opacity-75"></small>
                                            </div>
                                        </div>
                                        <a id="pc-open-product-link" href="#" class="btn btn-sm btn-outline-light d-none">
                                            <i class="bi bi-box-arrow-up-right me-1"></i>{{ __('Open Product') }}
                                        </a>
                                    </div>

                                    <!-- Pinned Product Summary Card -->
                                    <div id="pc-product-pin" class="px-4 py-2 border-bottom bg-light d-none align-items-center gap-3">
                                        <img id="pc-pin-thumb" src="{{ asset('default/default.jpg') }}" class="rounded border" width="44" height="44" style="object-fit: cover;">
                                        <div class="flex-grow-1 min-w-0">
                                            <div id="pc-pin-name" class="fw-semibold text-truncate"></div>
                                            <div class="small text-muted d-flex align-items-center gap-2">
                                                <strong id="pc-pin-price" class="text-primary"></strong>
                                                <span>•</span>
                                                <span id="pc-pin-stock"></span>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Messages -->
                                    <div id="pc-messages" class="flex-grow-1 overflow-auto p-4">
                                        <div id="pc-empty" class="d-flex flex-column align-items-center justify-content-center gap-2 h-100 text-muted text-center">
                                            <i class="bi bi-chat-dots fs-1 opacity-50"></i>
                                            <p class="fw-bold mb-0">{{ __('Product Conversations') }}</p>
                                            <p class="small mb-0">{{ __('Select a product thread on the left to view and reply.') }}</p>
                                        </div>
                                        <div id="pc-message-list"></div>
                                    </div>

                                    <!-- Attachment preview -->
                                    <div id="pc-attachment-preview" class="px-4 py-2 border-top bg-light d-none">
                                        <div class="d-flex align-items-center justify-content-between small">
                                            <span><i class="bi bi-paperclip text-primary me-1"></i><span id="pc-attachment-name"></span></span>
                                            <button type="button" id="pc-attachment-clear" class="btn btn-sm btn-link text-danger p-0">
                                                <i class="bi bi-x-circle-fill"></i>
                                            </button>
                                        </div>
                                    </div>

                                    <!-- Input Box -->
                                    <form id="pc-form" class="d-none border-top p-3 no-submit-loader" enctype="multipart/form-data">
                                        <div class="d-flex align-items-end gap-2">
                                            <input type="file" id="pc-file-input" class="d-none"
                                                accept=".jpg,.jpeg,.png,.gif,.webp,.pdf,.doc,.docx,.xls,.xlsx,.txt,.zip">
                                            <button type="button" id="pc-attach-btn" class="btn btn-light border rounded-circle"
                                                style="width: 40px; height: 40px;" title="{{ __('Attach image or file') }}">
                                                <i class="bi bi-paperclip"></i>
                                            </button>
                                            <textarea rows="1" id="pc-input" class="form-control"
                                                placeholder="{{ __('Type a message about this product...') }}"
                                                style="resize: none; max-height: 100px; overflow-y: auto;"></textarea>
                                            <button class="btn btn-primary rounded-circle d-flex align-items-center justify-content-center"
                                                type="submit" id="pc-send-btn" style="width: 40px; height: 40px;">
                                                <i class="bi bi-send-fill"></i>
                                            </button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        @endif
    </div>

@endsection

@push('scripts')
    <script>
        var isSendingMessage = false;
        let selectedUserId = null;
        let messageLists = '';

        $(document).ready(function() {
            connectPusherChat();
            fetchUsers();
        })

        let allUsersLists = [];

        document.addEventListener("DOMContentLoaded", function() {
            const textarea = document.getElementById("chat-input");

            textarea.addEventListener("keydown", function(event) {
                // Check if Enter is pressed without Shift
                if (event.key === "Enter" && !event.shiftKey) {
                    event.preventDefault(); // Prevents newline
                    handleSubmit(); // Call your submit function
                }
            });
        });

        $(document).on('click', '.chat-user-item', function() {
            $('#chat-logo').attr('src', $(this).data('profile-image'));
            $('#chat-name').text($(this).data('user-name'));

            const userID = $(this).data('id');
            $('.chat-user-item').removeClass('active');
            $(this).addClass('active');
            $(`#user-unreadMessage${userID}`).hide();
            $('#unread-message-badge').addClass('d-none');

            let loadderChat = ''

            loadderChat = `
                <div id="chat-loader" class="text-center d-flex justify-content-center align-items-center h-100 d-none">
                     <div class="spinner-border text-danger" role="status"></div>
                </div>
            `

            $('#chat-messages').html(loadderChat);

            selectedUserId = userID;

            fetchMessages(userID);

            window.history.replaceState({}, '', window.location.href.split('?')[0] + '?user=' + userID);

        });

        const handleSubmit = () => {
            const message = ($('textarea[name="message"]').val() || '').trim();
            if (message == '') {
                return
            }
            const userID = $('.chat-user-item.active').data('id');

            messageLists = `
                <div class="d-flex justify-content-end align-items-start gap-2 mb-3">
                    <div style="max-width: 75%;">
                        <div class="bg-light rounded px-3 py-2 mb-1" style="word-break: break-word; text-align: justify;">${linkify(message)}</div>
                        </div>
                        <img src="{{ $shop->logo }}" class="rounded-circle" width="40" height="40">
                    </div>
            `;

            $('#chat-messages').append(messageLists);

            messageLists = '';

            $(`.user-last-message${userID}`).text(message);

            setTimeout(() => {
                $('#chat-messages').scrollTop($('#chat-messages')[0].scrollHeight);
            }, 1);

            $('#chat-input').val('');

            setTimeout(() => {
                sendMessage(selectedUserId || userID, message);
            }, 100);

        }

        $(document).on('submit', '#chat-form', function(e) {
            e.preventDefault();
            handleSubmit();
        })

        const fetchUnreadMessages = async () => {
            await $.ajax({
                url: "/api/unread-messages",
                method: "GET",
                data: {
                    shop_id: "{{ $shop->id }}"
                },
                dataType: 'json',
                success: function(response) {

                    if (response.data.unread_messages > 0) {
                        $('#unread-message-badge').text(response.data.unread_messages).removeClass(
                            'd-none');
                    } else {
                        $('#unread-message-badge').addClass('d-none');
                    }
                },
                error: function(error) {
                    console.log(error);
                }
            });
        }

        const fetchUsers = async () => {
            await $.ajax({
                url: "/shop/get-users",
                method: "GET",
                headers: {
                    'X-CSRF-TOKEN': "{{ csrf_token() }}"
                },
                data: {
                    search: $('#search').val()
                },
                dataType: 'json',
                success: function(users) {
                    allUsersLists = users.data.data;
                    console.log(allUsersLists, 'allUsersLists');
                    let userList = '';

                    if (users.data.data.length == 0) {
                        userList += `
                        <li class="chat-user-item d-flex justify-content-between align-items-start p-3 mb-2 rounded bg-white chat-side-li-style active"
                            style="cursor: pointer;">
                            <div class="d-flex align-items-center gap-2">
                                <img src="{{ asset('default/default.jpg') }}" class="rounded-circle border"
                                    width="40" height="40" />
                                <div>
                                    <div class="fw-bold">{{ __('No Users Found') }}</div>
                                    <small class="text-muted">{{ __('No Messages') }}</small>
                                </div>
                            </div>
                            <small class="text-muted">{{ __('0 min ago') }}</small>
                        </li>
                    `;
                    }
                    users.data.data.forEach(user => {
                         const lastMessage = typeof user.last_message === 'string' ? user.last_message : '';
                        userList += `
                            <li id="chat-item-li" class="chat-user-item d-flex justify-content-between align-items-start p-3 mb-2 rounded bg-white chat-side-li-style"
                                style="cursor: pointer;" data-id="${user.user?.id}" data-user-name="${user.user?.name}" data-profile-image="${user.user?.profile_photo}" data-status="${user.user?.last_online}">
                                <div class="d-flex align-items-center gap-2">
                                    <img src="${user.user?.profile_photo}" class="rounded-circle border" width="40" height="40" />
                                    <div style="max-width: 75%;">
                                    <div class="user-name fw-bold m-0 p-0 d-flex align-items-center gap-1" style="word-break: break-all;">
                                        <span>${user.user?.name.slice(0, 10)}${user.user?.name.length > 10 ? '...' : ''}</span>
                                        ${user.unread_message_user > 0 ? `<span class="badge rounded-3 bg-danger" style="font-size: 8px;" id="user-unreadMessage${user.user?.id}">${user.unread_message_user}</span>` : ``}
                                    </div>
                                    <p class="user-last-message text-muted m-0" style="word-break: break-all;">
                                        ${lastMessage.slice(0, 10)}${lastMessage.length > 10 ? '...' : ''}
                                    </p>
                                    </div>
                                </div>
                                <div>
                                    <small class="text-muted" style="font-size: 8px;">${user?.last_message_time}</small>
                                </div>
                            </li>
                        `;
                    });

                    $('.chat-side-ul').html(userList);


                    if (selectedUserId) {
                        $(`#chat-item-li[data-id="${selectedUserId}"]`).addClass('active');
                    }

                    if (window.location.href.includes('user')) {
                        checkHasUser();
                    }
                },
                error: function(error) {
                    console.log(error);
                }
            })
        }


        const fetchMessages = async (userID) => {

            $("#chat-loader").removeClass('d-none')

            await $.ajax({
                url: `/shop/get-message`,
                method: "GET",
                headers: {
                    'X-CSRF-TOKEN': "{{ csrf_token() }}"
                },
                data: {
                    user_id: userID,
                },
                dataType: 'json',
                success: function(messages) {

                    let messageList = '';
                    let userOnline = messages.data.data.some(message => message.user_active_status ==
                        true)

                    if (userOnline) {
                        $('#chat-status').css('color', 'green').text('Online');
                    } else {
                        $('#chat-status').css('color', 'red').text('Offline');
                    }

                    messages.data.data.forEach(message => {
                        const isUser = message.type === 'user';

                        if (isUser) {
                            const hasProduct = message.product;
                            const hasNoMessage = message.message == null;
                            if (hasProduct && hasNoMessage) {

                                // Show product card only
                                messageList += `
                                <div class="d-flex justify-content-start align-items-start gap-2">
                                    <img src="${message.user?.profile_photo}" class="rounded-circle" width="30" height="30">
                                    <div class="d-flex gap-2 border rounded p-2">
                                        <img src="${message.product?.thumbnail}" class="rounded object-fit-cover" width="40" height="40" />
                                        <div>
                                            <div class="fw-semibold small">${message.product?.name}</div>
                                            <div class="d-flex justify-content-between align-items-center mt-1">
                                                <strong class="me-2">
                                                    $${message.product?.discount_price > 0 ? message.product?.discount_price : message.product?.price }
                                                </strong>
                                                <div class="text-warning small">
                                                    ★${message.product?.rating} <span class="text-muted">(${message.product?.total_reviews})</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="time-section text-start mb-3 ms-4">
                                    <small class="text-muted">${formatDate(message.created_at) }</small>
                                </div>
                            `;
                            } else {
                                // Show text messages
                                messageList += `
                                <div class="d-flex justify-content-start align-items-start gap-2">
                                    <img src="${message.user?.profile_photo}" class="rounded-circle" width="30" height="30">
                                    <div style="max-width: 85%;">
                                        <div class="bg-light rounded px-3 py-2 mb-1" style="word-break: break-word; text-align: justify;">${linkify(message?.message)}</div>
                                    </div>
                                </div>
                                <div class="time-section text-start mb-3 ms-4">
                                <small class="text-muted">${formatDate(message.created_at) }</small>
                                </div>
                            `;
                            }
                        } else {
                            messageList += `
                            <div class="d-flex justify-content-end align-items-start gap-2">
                                <div style="max-width: 85%;">
                                    <div class="rounded text-white px-3 py-2 mb-1" style="word-break: break-word; text-align: justify; background-color: #EE456B">
                                        ${linkify(message?.message)}
                                        </div>
                                </div>
                                <img src="${message.shop?.logo}" class="rounded-circle" width="30" height="30">
                            </div>
                            <div class="time-section text-end mb-3 me-4">
                                <small class="text-muted">${formatDate(message.created_at) }</small>
                            </div>
                        `;
                        }

                    });


                    $('#chat-messages').html(messageList);

                    $("#chat-loader").addClass('d-none')
                    setTimeout(() => {
                        $('#chat-messages').scrollTop($('#chat-messages')[0].scrollHeight);
                    }, 1);
                    $('#chat-input-box').removeClass('d-none');
                    $(`#user-unreadMessage${userID}`).hide();
                    // scrollBottom()
                },
                error: function(error) {
                    console.log(error);
                    $('#chat-input-box').addClass('d-none');
                }
            })
        }


        function linkify(text) {
            if (text) {
                const urlRegex = /(\bhttps?:\/\/[^\s]+)/g;
                return text.replace(urlRegex, function(url) {
                    const safeUrl = $('<div>').text(url).html(); // escape HTML
                    return `<a href="${safeUrl}" target="_blank" rel="noopener noreferrer">${safeUrl}</a>`;
                });
            }
            return text;
        }

        function checkHasUser() {
            const userID = window.location.href.split('user=')[1];

            let user = allUsersLists.find(user => user.id == userID);

            $('.chat-user-item').each(function() {
                if ($(this).data('id') == userID) {
                    $(this).addClass('active');
                    $('#chat-logo').attr('src', $(this).data('profile-image'));
                    $('#chat-name').text($(this).data('user-name'));

                    if ($(this).data('status') == true) {
                        $('#chat-status').css('color', 'green');
                        $('#chat-status').text('Online');
                    } else {
                        $('#chat-status').css('color', 'red');
                        $('#chat-status').text('Offline');
                    }
                    $(`#user-unreadMessage${userID}`).hide();
                }
            });

            fetchMessages(userID);
        }

        const sendMessage = (userID, message) => {

            if (!message) {
                return;
            }

            isSendingMessage = true

            $.ajax({
                url: `/shop/send-message`,
                method: "POST",
                headers: {
                    'X-CSRF-TOKEN': "{{ csrf_token() }}"
                },
                data: {
                    user_id: userID,
                    message: message,
                    type: "shop",
                },
                dataType: 'json',
                success: function(data) {
                    fetchUsers();
                    // fetchMessages(userID);
                    updateOnlineStatus();
                    isSendingMessage = false;
                },
                error: function(error) {
                    isSendingMessage = false;
                }
            })
        }


        const connectPusherChat = () => {
            var channel = pusher.subscribe('chat_shop_{{ $shop->id }}');
            channel.bind('send-message-to-shop', function(data) {
                fetchUsers();
                fetchUnreadMessageCountOnShop();
                if (selectedUserId === data.user_id) {
                    fetchMessages(selectedUserId);
                }
            });
        }

        let timeoutTwo;
        $('#search').on('keyup', function() {
            clearTimeout(timeoutTwo);
            timeoutTwo = setTimeout(function() {
                currentPage = 1;
                callPagination = true;
                fetchUsers();
            }, 500);
        });

        const updateOnlineStatus = () => {
            $.ajax({
                type: 'POST',
                url: "/update/last/seen",
                headers: {
                    'X-CSRF-TOKEN': "{{ csrf_token() }}"
                },
                dataType: 'json',
                success: function(response) {}
            });
        }

        const fetchUnreadMessageCountOnShop = () => {
            $.ajax({
                url: "/api/unread-messages",
                method: "GET",
                data: {
                    shop_id: shopID
                },
                dataType: 'json',
                success: function(response) {

                    if (response.data.unread_messages > 0) {
                        $('#unread-message-badge').text(response.data.unread_messages).removeClass(
                            'd-none');
                    } else {
                        $('#unread-message-badge').addClass('d-none');
                    }

                    console.log(response);

                },
                error: function(error) {
                    console.log(error);
                }
            });
        }

        const formatDate = (dateStr) => {
            const date = new Date(dateStr);
            const hours = date.getHours();
            const minutes = date.getMinutes().toString().padStart(2, '0');
            const ampm = hours >= 12 ? 'PM' : 'AM';
            const hour12 = (hours % 12) || 12;
            const day = date.getDate().toString().padStart(2, '0');
            const monthNames = ["Jan", "Feb", "Mar", "Apr", "May", "Jun",
                "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
            ];
            const month = monthNames[date.getMonth()];
            const year = date.getFullYear();
            return `${hour12}:${minutes} ${ampm}, ${day} ${month}, ${year}`;
        }
    </script>

    @if ($pcContext)
        <script>
            (function() {
                const pcViewerType = @json($pcContext['viewer_type']);
                const pcShopId = @json($pcContext['shop_id']);
                const pcThreadsUrl = @json(route('product-chats.threads'));
                const pcShowBase = @json(url('/product-chats/product'));
                const pcCsrf = @json(csrf_token());
                let pcSelectedProductId = @json($pcInitialProductId);
                let pcLastMsgId = 0;
                let pcRenderedIds = new Set();
                let pcSearchTimer = null;
                let pcPollTimer = null;
                let pcSending = false;

                function pcEsc(text) {
                    return $('<div>').text(text || '').html();
                }

                function pcLinkify(text) {
                    const escaped = pcEsc(text);
                    return escaped.replace(/(\bhttps?:\/\/[^\s<]+)/g, url =>
                        `<a href="${url}" target="_blank" rel="noopener noreferrer">${url}</a>`
                    ).replace(/\n/g, '<br>');
                }

                function pcFormatTime(isoStr) {
                    if (!isoStr) return '';
                    const d = new Date(isoStr);
                    return d.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' }) +
                        ', ' + d.toLocaleDateString([], { day: '2-digit', month: 'short', year: 'numeric' });
                }

                function pcUpdateTabBadge(count) {
                    const c = parseInt(count || 0, 10);
                    const $badge = $('#product-tab-unread-badge');
                    if (c > 0) {
                        $badge.text(c > 99 ? '99+' : c).removeClass('d-none');
                    } else {
                        $badge.addClass('d-none');
                    }
                    if (typeof window.fetchProductChatUnreadCount === 'function') {
                        window.fetchProductChatUnreadCount();
                    }
                }

                function pcFetchThreads() {
                    $.getJSON(pcThreadsUrl, { search: $('#pc-search').val() || '' }, function(res) {
                        const threads = res.data?.threads || [];
                        pcUpdateTabBadge(res.data?.total_unread || 0);

                        const $list = $('#pc-thread-list');
                        if (threads.length === 0) {
                            $list.html(`<li class="p-4 text-center text-muted small">{{ __('No product conversations yet. Open any product to start chatting.') }}</li>`);
                            return;
                        }

                        let html = '';
                        threads.forEach(t => {
                            const isActive = parseInt(t.product_id, 10) === parseInt(pcSelectedProductId, 10);
                            const subTitle = pcViewerType === 'admin'
                                ? `${pcEsc(t.shop_name)} • ${pcEsc(t.owner_name)}`
                                : `{{ __('Super Admin Inquiry') }}`;
                            html += `
                                <li class="pc-thread-item d-flex justify-content-between align-items-start p-3 mb-2 rounded bg-white chat-side-li-style ${isActive ? 'active' : ''}"
                                    style="cursor: pointer;" data-product-id="${t.product_id}">
                                    <div class="d-flex align-items-center gap-2 min-w-0">
                                        <img src="${pcEsc(t.product_thumbnail)}" class="rounded border flex-shrink-0" width="42" height="42" style="object-fit: cover;">
                                        <div class="min-w-0">
                                            <div class="fw-bold text-truncate d-flex align-items-center gap-1" style="max-width: 170px;">
                                                <span class="text-truncate">${pcEsc(t.product_name)}</span>
                                                ${t.unread_count > 0 ? `<span class="badge bg-danger rounded-pill" style="font-size: 9px;">${t.unread_count}</span>` : ''}
                                            </div>
                                            <div class="text-muted text-truncate" style="font-size: 11px; max-width: 175px;">${subTitle}</div>
                                            <div class="text-muted text-truncate" style="font-size: 11px; max-width: 175px;">${pcEsc(t.last_message)}</div>
                                        </div>
                                    </div>
                                    <small class="text-muted flex-shrink-0 ms-1" style="font-size: 10px;">${pcEsc(t.last_message_human)}</small>
                                </li>`;
                        });
                        $list.html(html);

                        if (!pcSelectedProductId && threads.length > 0 && $('#pane-product-chats').hasClass('active')) {
                            pcSelectThread(threads[0].product_id);
                        }
                    });
                }

                function pcRenderMessage(msg) {
                    const isMine = !!msg.is_mine;
                    let attHtml = '';
                    if (msg.attachment) {
                        if (msg.attachment.is_image) {
                            attHtml = `<div class="mt-1"><a href="${pcEsc(msg.attachment.url)}" target="_blank"><img src="${pcEsc(msg.attachment.url)}" class="img-fluid rounded border" style="max-height: 180px;"></a></div>`;
                        } else {
                            attHtml = `<div class="mt-1"><a href="${pcEsc(msg.attachment.url)}" target="_blank" class="small ${isMine ? 'text-white' : 'text-primary'}"><i class="bi bi-file-earmark-arrow-down me-1"></i>${pcEsc(msg.attachment.name)}</a></div>`;
                        }
                    }

                    const bubble = isMine
                        ? `<div class="rounded text-white px-3 py-2 mb-1" style="background-color: var(--theme-color, #EE456B); word-break: break-word;">${msg.message ? pcLinkify(msg.message) : ''}${attHtml}</div>`
                        : `<div class="bg-light rounded px-3 py-2 mb-1" style="word-break: break-word;"><div class="fw-semibold text-muted mb-1" style="font-size: 11px;">${pcEsc(msg.sender_name)} · ${pcEsc(msg.sender_role_label)}</div>${msg.message ? pcLinkify(msg.message) : ''}${attHtml}</div>`;

                    const seenIcon = isMine
                        ? `<span class="ms-1" data-pc-seen="${msg.id}"><i class="bi ${msg.is_seen ? 'bi-check2-all text-primary' : 'bi-check2 text-muted'}"></i></span>`
                        : '';

                    return `
                        <div class="mb-3">
                            <div class="d-flex ${isMine ? 'justify-content-end' : 'justify-content-start'} align-items-end gap-2">
                                ${!isMine ? `<img src="${pcEsc(msg.sender_avatar)}" class="rounded-circle border" width="32" height="32" style="object-fit: cover;">` : ''}
                                <div style="max-width: 75%;">${bubble}</div>
                            </div>
                            <div class="${isMine ? 'text-end me-1' : 'text-start ms-5'} text-muted" style="font-size: 10px;">
                                ${pcFormatTime(msg.created_at)} ${seenIcon}
                            </div>
                        </div>`;
                }

                function pcLoadMessages(productId, incremental = false) {
                    if (!productId) return;
                    const url = `${pcShowBase}/${productId}`;
                    $.getJSON(url, incremental && pcLastMsgId > 0 ? { after_id: pcLastMsgId } : {}, function(res) {
                        const data = res.data || {};
                        const product = data.product || {};
                        const shop = data.shop || {};

                        if (!incremental) {
                            $('#pc-header-name').text(pcViewerType === 'admin' ? (shop.owner_name || shop.name) : '{{ __('Super Admin') }}');
                            $('#pc-header-avatar').attr('src', pcViewerType === 'admin' ? (shop.owner_avatar || shop.logo) : '{{ asset('default/profile.jpg') }}');
                            $('#pc-header-sub').text(pcViewerType === 'admin'
                                ? `${shop.name || ''} • ${shop.is_online ? '{{ __('Online') }}' : '{{ __('Offline') }}'}`
                                : '{{ __('Product Inquiry Thread') }}');
                            $('#pc-header-self-badge').toggleClass('d-none', !data.is_own_root_shop);
                            $('#pc-open-product-link')
                                .attr('href', pcViewerType === 'admin' ? product.admin_show_url : product.shop_show_url)
                                .removeClass('d-none');

                            $('#pc-pin-thumb').attr('src', product.thumbnail || '{{ asset('default/default.jpg') }}');
                            $('#pc-pin-name').text(product.name || '');
                            $('#pc-pin-price').text(product.formatted_price || '');
                            $('#pc-pin-stock').text(`{{ __('Stock') }}: ${product.quantity ?? 0}`);
                            $('#pc-product-pin').removeClass('d-none').addClass('d-flex');
                            $('#pc-form').removeClass('d-none');
                        }

                        const msgs = data.messages || [];
                        const $box = $('#pc-messages');
                        const $list = $('#pc-message-list');
                        let appended = false;
                        msgs.forEach(m => {
                            if (!pcRenderedIds.has(m.id)) {
                                pcRenderedIds.add(m.id);
                                $list.append(pcRenderMessage(m));
                                appended = true;
                            }
                            if (m.id > pcLastMsgId) pcLastMsgId = m.id;
                        });

                        $('#pc-empty').toggleClass('d-none', pcRenderedIds.size > 0);
                        (data.seen_message_ids || []).forEach(id => {
                            $(`[data-pc-seen="${id}"]`).html('<i class="bi bi-check2-all text-primary"></i>');
                        });

                        if (appended) {
                            $box.scrollTop($box[0].scrollHeight);
                        }

                        pcUpdateTabBadge(data.total_unread || 0);
                    });
                }

                function pcSelectThread(productId) {
                    pcSelectedProductId = parseInt(productId, 10);
                    pcLastMsgId = 0;
                    pcRenderedIds = new Set();
                    $('#pc-message-list').empty();
                    $('.pc-thread-item').removeClass('active');
                    $(`.pc-thread-item[data-product-id="${pcSelectedProductId}"]`).addClass('active');
                    pcLoadMessages(pcSelectedProductId, false);
                }

                $(document).on('click', '.pc-thread-item', function() {
                    pcSelectThread($(this).data('product-id'));
                });

                $('#pc-search').on('keyup', function() {
                    clearTimeout(pcSearchTimer);
                    pcSearchTimer = setTimeout(pcFetchThreads, 350);
                });

                $('#pc-attach-btn').on('click', () => $('#pc-file-input').trigger('click'));
                $('#pc-file-input').on('change', function() {
                    const f = this.files && this.files[0];
                    if (f) {
                        $('#pc-attachment-name').text(f.name);
                        $('#pc-attachment-preview').removeClass('d-none');
                    } else {
                        $('#pc-attachment-preview').addClass('d-none');
                    }
                });
                $('#pc-attachment-clear').on('click', function() {
                    $('#pc-file-input').val('');
                    $('#pc-attachment-preview').addClass('d-none');
                });

                $('#pc-input').on('keydown', function(e) {
                    if (e.key === 'Enter' && !e.shiftKey) {
                        e.preventDefault();
                        $('#pc-form').trigger('submit');
                    }
                });

                $('#pc-form').on('submit', function(e) {
                    e.preventDefault();
                    if (pcSending || !pcSelectedProductId) return;

                    const text = ($('#pc-input').val() || '').trim();
                    const file = $('#pc-file-input')[0].files && $('#pc-file-input')[0].files[0];
                    if (!text && !file) return;

                    const fd = new FormData();
                    if (text) fd.append('message', text);
                    if (file) fd.append('attachment', file);

                    pcSending = true;
                    $('#pc-send-btn').prop('disabled', true).html('<span class="spinner-border spinner-border-sm" role="status"></span>');

                    $.ajax({
                        url: `${pcShowBase}/${pcSelectedProductId}/messages`,
                        method: 'POST',
                        headers: { 'X-CSRF-TOKEN': pcCsrf },
                        data: fd,
                        processData: false,
                        contentType: false,
                        dataType: 'json',
                        success: function(res) {
                            const msg = res.data?.message;
                            if (msg && !pcRenderedIds.has(msg.id)) {
                                pcRenderedIds.add(msg.id);
                                $('#pc-message-list').append(pcRenderMessage(msg));
                                if (msg.id > pcLastMsgId) pcLastMsgId = msg.id;
                                $('#pc-empty').addClass('d-none');
                                const $box = $('#pc-messages');
                                $box.scrollTop($box[0].scrollHeight);
                            }
                            $('#pc-input').val('');
                            $('#pc-file-input').val('');
                            $('#pc-attachment-preview').addClass('d-none');
                            pcFetchThreads();
                        },
                        error: function(xhr) {
                            if (typeof toastr !== 'undefined') {
                                toastr.error(xhr.responseJSON?.message || 'Failed to send message');
                            }
                        },
                        complete: function() {
                            pcSending = false;
                            $('#pc-send-btn').prop('disabled', false).html('<i class="bi bi-send-fill"></i>');
                        }
                    });
                });

                $(document).ready(function() {
                    pcFetchThreads();
                    if (pcSelectedProductId > 0) {
                        pcSelectThread(pcSelectedProductId);
                    }

                    if (typeof pusher !== 'undefined' && pusher && pusher.key) {
                        const channelName = pcViewerType === 'admin' ? 'product_chat_admin' : `product_chat_shop_${pcShopId}`;
                        const ch = pusher.subscribe(channelName);
                        ch.bind('product-chat-message', function(data) {
                            pcFetchThreads();
                            if (pcSelectedProductId && parseInt(data.product_id, 10) === parseInt(pcSelectedProductId, 10)) {
                                pcLoadMessages(pcSelectedProductId, true);
                            }
                        });
                    }

                    pcPollTimer = setInterval(function() {
                        if ($('#pane-product-chats').hasClass('active')) {
                            pcFetchThreads();
                            if (pcSelectedProductId) {
                                pcLoadMessages(pcSelectedProductId, true);
                            }
                        }
                    }, 3000);
                });

                $(window).on('beforeunload', function() {
                    if (pcPollTimer) clearInterval(pcPollTimer);
                });
            })();
        </script>
    @endif
@endpush
