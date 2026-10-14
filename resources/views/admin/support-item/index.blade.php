@extends('layouts.app')

@section('title', __('Support Items'))

@section('content')
    <div class="page-title mb-4">
        <div class="d-flex flex-wrap gap-2 align-items-center justify-content-between">
            <div>
                <h4 class="mb-1 d-flex align-items-center gap-2">
                    <i class="bi bi-patch-check text-primary"></i> {{ __('Support Items') }}
                </h4>
                <p class="text-muted mb-0 small">
                    {{ __('Manage trust badges displayed on your storefront (English & বাংলা / Bangla translations, icons, and visibility).') }}
                </p>
            </div>
            <span class="badge bg-primary-subtle text-primary border border-primary-subtle px-3 py-2 rounded-pill">
                <i class="bi bi-translate me-1"></i> {{ __('Primary: English | 2nd: বাংলা (Bangla)') }}
            </span>
        </div>
    </div>

    <div class="row g-4">
        @foreach ($supportItems as $supportItem)
            <div class="col-lg-6">
                <form action="{{ route('admin.support-item.update', $supportItem) }}" method="POST"
                    enctype="multipart/form-data" class="h-100" id="supportItemForm{{ $supportItem->id }}">
                    @csrf
                    <div class="card h-100 shadow-sm border">
                        <div class="card-header d-flex align-items-center justify-content-between bg-body-tertiary border-bottom py-3">
                            <div class="d-flex align-items-center gap-3">
                                <div class="bg-white border rounded d-flex align-items-center justify-content-center shadow-sm p-1"
                                    style="width: 44px; height: 44px; min-width: 44px;">
                                    <img id="previewIcon{{ $supportItem->id }}" src="{{ $supportItem->icon_url }}"
                                        alt="{{ $supportItem->title }}"
                                        style="max-width: 32px; max-height: 32px; object-fit: contain;">
                                </div>
                                <div>
                                    <h6 class="mb-0 fw-semibold text-dark">{{ $supportItem->title }}</h6>
                                    <small class="text-muted" id="headerSubTitle{{ $supportItem->id }}">
                                        {{ $supportItem->ar_title ?: 'বাংলা শিরোনাম নেই' }}
                                    </small>
                                </div>
                            </div>

                            <div class="d-flex align-items-center gap-2">
                                <span class="badge {{ $supportItem->is_active ? 'bg-success' : 'bg-secondary' }}"
                                    id="statusBadge{{ $supportItem->id }}">
                                    {{ $supportItem->is_active ? __('Active') : __('Inactive') }}
                                </span>
                                <label class="switch mb-0" data-bs-toggle="tooltip" title="{{ __('Click to toggle active status') }}">
                                    <input type="checkbox" class="support-item-toggle"
                                        id="statusToggle{{ $supportItem->id }}"
                                        data-id="{{ $supportItem->id }}"
                                        data-url="{{ route('admin.support-item.toggle', $supportItem) }}"
                                        {{ $supportItem->is_active ? 'checked' : '' }}>
                                    <span class="slider round"></span>
                                </label>
                                <input type="hidden" name="is_active" id="hiddenIsActive{{ $supportItem->id }}"
                                    value="{{ $supportItem->is_active ? '1' : '0' }}">
                            </div>
                        </div>

                        <div class="card-body">
                            <div class="row g-3">
                                <div class="col-12">
                                    <label class="form-label fw-medium">{{ __('Icon') }} <small class="text-muted">({{ __('SVG, PNG, JPG, or WEBP') }})</small></label>
                                    <input type="file" name="icon" class="form-control"
                                        accept="image/*,.svg"
                                        onchange="previewSupportIcon(event, 'previewIcon{{ $supportItem->id }}')">
                                    <small class="text-muted d-block mt-1">
                                        {{ __('Choose an image to preview instantly. Recommended size: 64x64px or SVG.') }}
                                    </small>
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label fw-medium">{{ __('Title') }} <span class="text-muted">(English)</span> <span class="text-danger">*</span></label>
                                    <input type="text" name="title" class="form-control"
                                        value="{{ old('title', $supportItem->title) }}"
                                        placeholder="e.g. Secure Payments" required>
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label fw-medium text-primary">
                                        <i class="bi bi-translate me-1"></i>{{ __('Title (বাংলা / Bangla)') }}
                                    </label>
                                    <input type="text" name="ar_title" class="form-control"
                                        value="{{ old('ar_title', $supportItem->ar_title) }}"
                                        placeholder="যেমন: নিরাপদ পেমেন্ট"
                                        oninput="document.getElementById('headerSubTitle{{ $supportItem->id }}').innerText = this.value || 'বাংলা শিরোনাম নেই'">
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label fw-medium">{{ __('Description') }} <span class="text-muted">(English)</span> <span class="text-danger">*</span></label>
                                    <input type="text" name="description" class="form-control"
                                        value="{{ old('description', $supportItem->description) }}"
                                        placeholder="e.g. 100% safe & trusted" required>
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label fw-medium text-primary">
                                        <i class="bi bi-translate me-1"></i>{{ __('Description (বাংলা / Bangla)') }}
                                    </label>
                                    <input type="text" name="ar_description" class="form-control"
                                        value="{{ old('ar_description', $supportItem->ar_description) }}"
                                        placeholder="যেমন: ১০০% নিরাপদ ও বিশ্বস্ত লেনদেন">
                                </div>
                            </div>
                        </div>

                        <div class="card-footer bg-white border-top py-3 d-flex align-items-center justify-content-between">
                            <span class="text-muted small">
                                <i class="bi bi-sort-numeric-down me-1"></i>{{ __('Display Order') }}: <strong>#{{ $supportItem->order }}</strong>
                            </span>
                            <button type="submit" class="btn btn-primary px-4">
                                <i class="bi bi-check-lg me-1"></i> {{ __('Update') }}
                            </button>
                        </div>
                    </div>
                </form>
            </div>
        @endforeach
    </div>
@endsection

@push('scripts')
<script>
    function previewSupportIcon(event, previewId) {
        const file = event.target.files[0];
        if (file) {
            const previewElement = document.getElementById(previewId);
            if (previewElement) {
                previewElement.src = URL.createObjectURL(file);
            }
        }
    }

    document.addEventListener('DOMContentLoaded', function () {
        const toggles = document.querySelectorAll('.support-item-toggle');

        toggles.forEach(toggle => {
            toggle.addEventListener('change', function () {
                const itemId = this.getAttribute('data-id');
                const url = this.getAttribute('data-url');
                const isChecked = this.checked;
                const statusBadge = document.getElementById('statusBadge' + itemId);
                const hiddenInput = document.getElementById('hiddenIsActive' + itemId);

                // Update hidden input immediately to maintain state
                if (hiddenInput) {
                    hiddenInput.value = isChecked ? '1' : '0';
                }

                // Send AJAX toggle request
                fetch(url, {
                    method: 'POST',
                    headers: {
                        'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]')?.getAttribute('content') || '{{ csrf_token() }}',
                        'Accept': 'application/json',
                        'Content-Type': 'application/json'
                    }
                })
                .then(response => {
                    if (!response.ok) {
                        throw new Error('Network response was not ok');
                    }
                    return response.json();
                })
                .then(data => {
                    const active = data.is_active !== undefined ? data.is_active : isChecked;
                    if (statusBadge) {
                        statusBadge.className = 'badge ' + (active ? 'bg-success' : 'bg-secondary');
                        statusBadge.innerText = active ? "{{ __('Active') }}" : "{{ __('Inactive') }}";
                    }
                    if (hiddenInput) {
                        hiddenInput.value = active ? '1' : '0';
                    }

                    if (typeof toastr !== 'undefined') {
                        toastr.success(data.message || "{{ __('Status updated successfully') }}");
                    }
                })
                .catch(error => {
                    console.error('Error toggling status:', error);
                    // Revert toggle state on failure
                    toggle.checked = !isChecked;
                    if (hiddenInput) {
                        hiddenInput.value = !isChecked ? '1' : '0';
                    }
                    if (statusBadge) {
                        statusBadge.className = 'badge ' + (!isChecked ? 'bg-success' : 'bg-secondary');
                        statusBadge.innerText = !isChecked ? "{{ __('Active') }}" : "{{ __('Inactive') }}";
                    }

                    if (typeof toastr !== 'undefined') {
                        toastr.error("{{ __('Failed to update status. Please try again.') }}");
                    }
                });
            });
        });
    });
</script>
@endpush
