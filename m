Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952219;
	b=45n/9m40flOCEmUAOM3yCGRMx98A01dPtm4rqa+rZbdcuLQ5pFZsvIVYo5lqmMw37v01
	 zhWPQS2hV1Le4ui2QEi3GM2A1XVdvSe+q0c9ekZioPsrNGWhnnOkEy2kJNq+cOKg9YxVG
	 toXhI8lQrX1iYQKZ77ET2uONclkYzL/UcBpuzmFKPxE3m0me4ChtGofty+aJE/bM8ZqSX
	 l5fwqwQqCpk1ruI1QLnC3tUUObQdJRqdBCrrMlLOUHy5wMZHszvoz/Nr6jRRpXEcTa/aM
	 KVvCz/9R1+NQ2mHmGVg5PHh9XZQ3SSYROkqrq/l1RLa8HSCYitvG0RX8d7MBDrDyJEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Up52CMH6/hGgI+D6aYI89f0C8Pa2k+oiKGw23/udMKg=;
	b=h/jIW3o9eL9EvVqZVicbdJzVc5447+brySLsh9VAUGE0uuU8y7l+OKpOlcxNAL3wer1u
	 nH7M4UuVsD2wEJj3CFmYwGWVpXba8GR+3BCXgq9Ld6hynfkoDuxs4Elp2HS5grgz0nO3q
	 H82DlFhFBxMfI/Z2ptcUX/gtAC58ekz1spi/Kxx7IhF04HIGULbgSB45V6HH5Ri590c+W
	 WScuyh2Ok75eOsUyiDzdzAbLvT4mOem9x8FI/tiY1Xw1MGtcs5xi4L+XDqEUz+MeU5GJE
	 JvE/PbVxMiNSJtotsrPopA1OJU0EIf4I8cUWMDbtBqtwOza8CwSlCkRh8Ru+Vk4sc0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fXLpfC97;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7513D606A327
	for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 11:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7513D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fXLpfC97
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so5949729f8f.2
        for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 03:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952217; x=1796557017; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Up52CMH6/hGgI+D6aYI89f0C8Pa2k+oiKGw23/udMKg=;
        b=fXLpfC970DePXEO06nFGovrSi9B1XmrHKiZxCMuHxScR+4ji3t/8AfZDi65UH9FDtj
         Sasnv1SgduyP0U5zOcMotVtgqBOegnEhk2LmuIw7UIvZSyvS0KVpmANRtXVQK3kcssnl
         /u6btSul0o8XrvyrY4LI8eLxUReYuhFTQ8c5INaJxyah4Ph9msAPq+OocDzKV60DiHyN
         KloHdGzrVZzQORm+n6QE6SYLkx6oi4+c9IelApIqkRyeW/0zVm3BXDwIEbg1pVG3Zg+P
         ZzOdtqj4XoEqlKCDpRGWunZxiZkGGqDXWHwyas4rlUK52PRWRrnRjj0lz11gU14acTXF
         noaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952217; x=1796557017;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Up52CMH6/hGgI+D6aYI89f0C8Pa2k+oiKGw23/udMKg=;
        b=1BbCmc4UYZb3DRlyREPkLi+kdS5fN0HqkP8FCvmxZPu+dEz2vniy0XUA3tG1cSHdV2
         Onryt8Bw80At8urpa+4PwB1+C66Fs0lhT1wD44/5ZQp7SlN9CVSjLtsJm7m66NJwwZaL
         vx63+vJV5fzgs8NWBc2nZve/tGaDM9rAs+8DNE+DIgEk7pge1cZYUjHuqppN/HR/0z5z
         F1uNVg4K+PTQYj9az68b5qhZ69k3k8oQvoQ3D1D7o59MXJ8lzQvHlLwMpkK8izUwav6X
         CObC2UoZvdcWKYifSC6jnUfUBE+34mtJsThGH7CRibThtg6zUCQSANUpvxGdtKZngTWz
         KG9Q==
X-Forwarded-Encrypted: i=1; AL+hErHQd3S3M5NXWt9MJijfq6gUIycvzlHNxO7Vjvm7OejkP+ByPoMEWUwzeVSb8xilUajN+CJYHpn+lxtAgbQmFxTr@vger.kernel.org
X-Gm-Message-State: APuU4Z/sJZvruU8pxpL6k3P/WlA4HGEq1exeeJL3iCwsD8J8lpf75EPu
	MPJAJ9munoNfkmP/7ARY7d0iHj5iCzEmRIxNZ8TSdVe82cvHlJVau+pAGIOCrJriAvM=
X-Gm-Gg: AZFdTZcWbRWlGGnEC1cKbhSpASnaGscYWV4IhtBuZxV6LsRkyrUIaOnKKzkkKv4mqD6
	psNMuqgvpmRCeLqit+iKwwjd5PlkaZoAYH4njjOljAx/bHVZipeUbqm94LWaXMxAFJniIKS12JW
	QQdz/ZjSguNHsx2ZwpLvmBJNjwYsVyASAzsmfIsTWfqEZva+XWvzb/0gHeupXUUmkZJeSC4o2Q/
	BdQPec0IeN+d+vcbh2n8IPQKEieAe7XzgmHlXVESxZtkYECwsTQl7q9GoUit4op9ZuO5W3bnxNv
	t7adU990f5T0GItxpDiG1hgtkSP/FSrvhNiB9smagK+RezEnG/QPP7zQ/Q3K84yRbTbkKuoD0lS
	w7YELuMT5Y40lC7lyGFiecE5Tg5qR+1wFT75TI1jzpXEzVEqoFU9SRY5X5UnTVnbWb9i5bYsTAk
	mJFN2F6VkKPalODPtBgZhbw2oHprDjURzrXl5naSn62iRZ0ovHcvFxgg8wJoLncF45ephR5WEXB
	4E9RflkZ2IOtQxgFzLendTxf8F3TaLXGvVwswHOAgcY5p9kJS5BHlM/4SCjRnPYw2XCQnT4qMsO
	ZeHHcqMgKDkjcxGkf2SNFpn1JRGnDUiBW7oPwrPM8D+z3SR+39Rn/pnjzlPxilWJhv9muiuBmKR
	cKr8guI1GyEVKex0beVMC5ajUPR4B4O718hsKy4mwVXSGSA6xSg==
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr599751225e9.31.1795952216666;
        Sun, 29 Nov 2026 03:36:56 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:36:56 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Subject: [PATCH v4 00/14] New DRM accel driver for Texas Instruments' C7x
 DSPs
Date: Sun, 29 Nov 2026 12:35:33 +0100
Message-Id: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAUODGsC/22NwQ6CMAxAf4Xs7My6ji3z5H8YDxOq7AAzDBeV8
 O8ODmiCx9f2vY4sUu8pskMxsp6Sjz50GdSuYFXjuhtxX2dmUkgtAJAPjWspckQF0jhZW6hZPr7
 3dPXPJXQ6Z258HEL/WroJ5ukmkYALbi1akRcWTXUcQkuP5N8hhn1HA5tDSf7KapVllskqpzVqE
 qX4L+Mqg5Dfz5hldBclnAMDpdnK0zR9AOcIP8QcAQAA
X-Change-ID: 20260113-thames-334127a2d91d
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

This series adds a new DRM accel driver that supports the C7x DSPs
inside some Texas Instruments SoCs such as the J722S (the only SoC
currently supported). These can be used as accelerators for various
workloads, including machine learning inference.

This driver attaches to the DSPs through remoteproc and talks to the
firmware running on them through shared memory and a mailbox. The
firmware is the accelerator's command processor: the driver pushes Jobs
onto a per-core Ring in shared memory and rings a mailbox doorbell; the
firmware runs each Job's Kernel in the DSP's user mode on the client's
own page table, writes the Job's sequence number when the Job is done
and rings back.

The kernel driver itself allocates buffers, manages contexts and submits
jobs to the DSP firmware. It also populates the per-client page tables
with io-pgtable-arm.

No carveout holds buffers any more: every buffer is the kernel driver's
and mapped through the DSP's MMU in the client's own page table, which
answers Andrew F. Davis's question on v2. The one reserved region the
driver uses is the first 256 KiB of the IPC pool, where the handshake,
the Ring, the Context table and the Jobs' transfer tables live. A buffer
that a DMA transfer names must be physically contiguous, since the DRU
does not go through the MMU; the client asks for that at creation. Such
a buffer is coherent memory the CPU maps write-combined, as Ethos-U and
vc4 do, from the default CMA pool, which a model's largest buffer can
exceed.

If there is more than one C7x DSP core, the driver will load balance
jobs between them with drm-gpu-scheduler.

The firmware isolates clients by using its MMU to protect their memory
and by running their kernels at a lower privilege level.

Besides executing user-generated DSP kernels, the firmware can also
execute DMA transfers at the request of userspace. These don't go via
the MMU, so are validated by the kernel driver.

The source code for the firmware running on the DSP is available at:
https://gitlab.freedesktop.org/tomeu/thames-firmware/ mostly under the MIT
license. The ABI with the firmware is defined in a shared header with
versioning. This series was tested with the firmware at its tag
thames-v4.

Known limitations of this version:

- Runtime power management is not implemented (system suspend and
  resume are).
- The J722S does not resume from s2idle with TI's shipped
  system-controller firmware, on the EVM or on the BeagleY-AI, with or
  without this driver loaded. The driver's suspend and resume callbacks
  ran on the BeagleY-AI as the freeze and thaw of a hibernation attempt,
  also with Jobs in flight, but never across a real suspend.
- The submit IOCTL waits on no sync object, which a Vulkan driver will
  need.
- The 4D block move is the only DMA transfer type accepted.
- One firmware image serves both cores; a core found running another
  firmware stays offline after the handshake's five seconds, until
  remoteproc stops and starts it.
- The DRU channel stride is stated for the J722S instead of queried.
- The J722S is the only SoC this version runs on.

Two additions were needed in the device tree bindings:

- a second mailbox doorbell, since remoteproc's own serves rpmsg and
  this firmware rings the Ring's; and
- reg entries for the AUX SRAM and the DMA engine's registers, which
  the driver maps into every client's page table.

Everything else is done in userspace, as a Gallium driver (also called
thames) that is part of the Mesa3D project: https://docs.mesa3d.org/teflon.html

Userspace portion of the driver: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/39298

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
---
Changes in v4:
- The firmware requests its own timer from the system controller; the
  timers' power domains are gone from the bindings, the device tree and
  the driver
- A core is attached whenever remoteproc starts it; the probe no longer
  boots cores or defers while remoteproc's auto-boot is pending
- The platform device is created only with an available C7x node
- The capability query carries the kernel driver's own limits and the
  hardware ID
- Contiguous buffers come from the GEM DMA helper, coherent and
  write-combined
- Client buffers are no longer 2 MiB aligned and are mapped in 4 KiB
  pages only (Christian König)
- A buffer unbound while Jobs of its Context may run is kept until they
  end
- A transfer's destination is bounded by the counts the DRU walks
- After a reset the firmware empties the Ring; the kernel no longer
  moves its head
- The uAPI comments state each errno
- The driver depends on 4 KiB host pages
- List the two sub-mailboxes as items (Krzysztof Kozlowski)
- Smaller changes are listed in each patch
- Link to v3: https://patch.msgid.link/20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net

Changes in v3:
- Shared-memory ring and mailbox doorbell replace rpmsg
- The kernel driver writes the client page tables
- Buffers are bound at userspace-chosen DSP addresses
- Kernels run in the DSP's user mode; faults reported per job
- DRU transfers submitted by userspace, checked and translated by the kernel driver
- System suspend and resume
- Versioned firmware ABI; hardware ID reported and checked against the SoC
- Firmware rewritten bare-metal, MIT
- Link to v2: https://lore.kernel.org/r/20260114-thames-v2-0-e94a6636e050@tomeuvizoso.net

Changes in v2:
- Add thames_accel.h UAPI header (Robert Nelson).
- Link to v1: https://lore.kernel.org/r/20260113-thames-v1-0-99390026937c@tomeuvizoso.net

To: Bjorn Andersson <andersson@kernel.org>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Suman Anna <s-anna@ti.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
To: Oded Gabbay <ogabbay@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Kees Cook <kees@kernel.org>
To: "Gustavo A. R. Silva" <gustavoars@kernel.org>
To: Sumit Semwal <sumit.semwal@linaro.org>
To: Christian König <christian.koenig@amd.com>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
To: Nishanth Menon <nm@ti.com>
To: Vignesh Raghavendra <vigneshr@ti.com>
To: Tero Kristo <kristo@kernel.org>
To: Philipp Stanner <phasta@kernel.org>
Cc: linux-remoteproc@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: linux-hardening@vger.kernel.org
Cc: linux-media@vger.kernel.org
Cc: linaro-mm-sig@lists.linaro.org
Cc: linux-doc@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org

---
Tomeu Vizoso (14):
      dt-bindings: remoteproc: k3-dsp: Add the L2 auxiliary and DRU regions
      dt-bindings: remoteproc: k3-dsp: Allow a second sub-mailbox
      accel/thames: Add header with IPC definitions
      accel/thames: Add driver for the C7x DSPs in TI SoCs
      accel/thames: Create a context per client on device open
      accel/thames: Add IOCTLs for BO creation and mapping
      accel/thames: Add support for submitting DMA operations
      accel/thames: Add IOCTLs for job creation and submission
      accel/thames: Recover from faults and timeouts
      accel/thames: Add IOCTL for memory synchronization
      accel/thames: Install memory mappings populated and dirty
      Documentation: accel/thames: Add initial docs
      arm64: dts: ti: k3-j722s: Add the AUX L2 SRAM and DRU regions
      arm64: dts: ti: k3-j722s: Add second submailbox to the C7x cores

 Documentation/accel/index.rst                      |    1 +
 Documentation/accel/thames/index.rst               |   54 +
 .../bindings/remoteproc/ti,k3-dsp-rproc.yaml       |   18 +-
 MAINTAINERS                                        |    9 +
 arch/arm64/boot/dts/ti/k3-j722s-main.dtsi          |   16 +-
 .../boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi      |   16 +-
 arch/arm64/boot/dts/ti/k3-j722s.dtsi               |    4 +
 drivers/accel/Kconfig                              |    1 +
 drivers/accel/Makefile                             |    3 +-
 drivers/accel/thames/Kconfig                       |   32 +
 drivers/accel/thames/Makefile                      |   12 +
 drivers/accel/thames/thames_abi.h                  |  242 ++++
 drivers/accel/thames/thames_core.c                 |  808 ++++++++++++
 drivers/accel/thames/thames_core.h                 |  120 ++
 drivers/accel/thames/thames_device.h               |  112 ++
 drivers/accel/thames/thames_drv.c                  |  588 +++++++++
 drivers/accel/thames/thames_drv.h                  |   83 ++
 drivers/accel/thames/thames_gem.c                  | 1080 ++++++++++++++++
 drivers/accel/thames/thames_gem.h                  |   74 ++
 drivers/accel/thames/thames_job.c                  | 1333 ++++++++++++++++++++
 drivers/accel/thames/thames_job.h                  |   86 ++
 drivers/accel/thames/thames_trace.h                |   77 ++
 drivers/accel/thames/thames_transfers.c            |  401 ++++++
 drivers/accel/thames/thames_transfers.h            |   52 +
 include/uapi/drm/thames_accel.h                    |  820 ++++++++++++
 25 files changed, 6031 insertions(+), 11 deletions(-)
---
base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
change-id: 20260113-thames-334127a2d91d

Best regards,
--  
Tomeu Vizoso <tomeu@tomeuvizoso.net>

