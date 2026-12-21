Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872261;
	b=O7v/vK4JlXT++33zufODs/EaQ6ow7cieLp/JQdd8DngScq06pDmg/Qv3PA4HmR8qdZUv
	 tIJl35SMIPc1MOt5Xw7uDImaL+ujjI36XN9u0aAeVkbFqJDA/c2wUwepb/7Od87HYe35z
	 aLxS8RvKMkA/8of/SB2DN84ZooJEY0MXcOetz7rmNSAPL9PcUHk7r0g8RinU3EUjOwQrN
	 1K/XjzHiBaDNSFfazWiaYgIEnASpFpF5zxJxfr7QMJPrWXUdRCm8JzKEFWcim3nj+PA0Y
	 26Ce0XE3iS3FC1m2vktyPzMIrHNUr8DIzz1hqEPZ2ZXSirNX9xXdIwG+6F2XrIl/vRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Vj8/V70QMVKXdnnkVO8RYHrYK9IbGa19i6HQBIcOkbY=;
	b=wiCEykDwN2bnXT11I2HXK2Tki49A2d4MohZLo6hnmRUIEnainSK+0xfF36wLMqKqbeel
	 w+YLg3lzCBrBhCvTi/08STal3uuRa1UTZri9OycJOZKDjhLtHUM4z97UgQRLfGfEajJXz
	 jQ1X7LZZBOUArgnFWw2KC2NGygeKf9UOIDcPS/+Bk9iBwlXflHSfsIRMQZxfHb+H75Gy3
	 LhIFIUNkPVodK/U6fDqnv1uMnkRk6Ue4rszj29ynrIQ/YH7qRMry4DzIJfN9v7sZlNmER
	 ekyfLVKSMz3oiRs7JAsXvVCI7d7Thpe+xGONzclDH2rmveJo1j7Y486AMd8/CZy3R8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fbj4ztvL;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2CC606A333
	for <linux-remoteproc@vger.kernel.org>; Mon, 21 Dec 2026 16:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B2CC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fbj4ztvL
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-7206decfbc3so2521012eaf.2
        for <linux-remoteproc@vger.kernel.org>; Mon, 21 Dec 2026 08:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872259; x=1798477059; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vj8/V70QMVKXdnnkVO8RYHrYK9IbGa19i6HQBIcOkbY=;
        b=Fbj4ztvLsOYwqTWCXIG4GvMHjbeIIX/RsQXt4UV8ViZ8r1a5NsoMouXiXVdXUZp6Tq
         qE2yMe6rphUGNDfYspAmKbBNU2BxaSquTJAoySRoEwRLTqKO3o37r8PEFt4yuKWmoG6B
         bCRHJV51QJOqjEof1fRVBE5AxCGb4PEyVuyXLRPSKb+M+bt6YLrjWX3Pf7a3oNNfSa9z
         zQaFlq+8EB9od3/wqA0oSJZaP5soqlZb40Uo/GwznvdV81b7Kx478z8vf5v9/akMd9QJ
         zLGCfnm/j9Q5qETDpu36HBhD610/HSwN0d1yZ0pVe6fI8u+3tukFtR87KOc5w7sptSCH
         wTeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872259; x=1798477059;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vj8/V70QMVKXdnnkVO8RYHrYK9IbGa19i6HQBIcOkbY=;
        b=lNKIJMorteXpB/AyA94nW/rQipDEPb2oYDFcOnzXzkr7aIupgjaHaK8D5UsWQ5XNDT
         3DSjwPwsw2Uk4G2GVy1Z/lK3K/URQpyzkl5C62Jkcev39/aiZvOvWz/u4wifivHOwLnQ
         ribJ3pxZj+n6XH9zj+ft1K7/LrjVE9Jc2WGeb9Dz0zj08hx1m61eRnKA0mN0XXpJrctf
         PeFH3ynOdgfoq83Hy7THkKPIvJZOYQQrDcoynyuLKhqSn7bpxdX7ObAh4P+UQlMCs7nB
         aIMuNPa5trOStP5kKzssSu3zoyl3v3aEbjm3C+KKOfrhZCedbZmCSkIOfKxknOAAnGWw
         pOLg==
X-Forwarded-Encrypted: i=1; AL+hErH667vuRuSJKYO+gLfO23MM2TH5CEvORWmMjxxShCzTMR8VfnxoD8f2yIhzJz/jCzAbmn01sKQanKZrqybyvTgx@vger.kernel.org
X-Gm-Message-State: AB4q+uF9Om4dvVSvEIsn0L0PFpeTdlMnkI80INBb7Y42XQRidLfOa7Pa
	dGxgP/ax5mRcKbeaBxm0N3sE5NFG2wdp0kDtUFQGKuAL3uzm+m2UDEqr
X-Gm-Gg: AZFdTZcranwaHDG5g1iKaJrAmqY/3ooE33agdZoNCMtKZ0WZJ6nTVqQUCtvacb1oNQ5
	9e+3yksxgnguYEJDoNzRu/opiHhuO9AgDG9+gxxBSehnf/8dncFMv4LxuiaNDkmi/MfW5W6Rnrz
	mAyA6S2Y30rdJDh2UfF4vgKnSVaLxP8yJehm7NZew4mMXn3MNFkecSnjecHin2DFuXpUbxUzW7d
	uMc7kk8LRkukiBpYr8ejs8fYnc4VYg2zaTKAunXhdL83TlFBOJNHlKmbVcAX3qvuBDA8ZmbUxqO
	SQEhnhhqh66oj7z4ibyqkq7eBcn8OVA/ivvnjdMWQcVI1Y/ADoMF6SZy7TXZ1uV/nK76PbpQTX9
	iY8g84LjbomoK0BO6D2UEEHr8vfssO0J4/niBpbZk6GI2LMTLHW6f9+F6pX5p61jnVJu9phKGmI
	sRBxg84wJUJEVpI8xdjtqvlcDWoHDRFA4ILDS8FukOPFnO9jTnIaRw/TH7uDKbPRWuJCOThUOdM
	7WTewjdZdJN8Ar1fkSwi6pc0KwOSvzsIV442lkxWmDpBCnfXSguJsiDmBWZJkAZfGmeKQJdW86X
	SvdCsO3/VqtQpbSRu88TAB9hLvdgQO8USN1iPVD8I75lbYnPH5NO2p0Eb6Tr/mknA2tjzsijN93
	vsLE4xEpJr15J
X-Received: by 2002:a05:6820:f027:b0:71d:88e8:ca27 with SMTP id 006d021491bc7-72ec8675480mr5877361eaf.81.1797872259193;
        Mon, 21 Dec 2026 08:57:39 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm5685590eaf.7.2026.12.21.08.57.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:57:38 -0800 (PST)
From: Tim Michals <tcmichals@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	linux-sunxi@lists.linux.dev,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Tim Michals <tcmichals@gmail.com>
Subject: [PATCH v4 0/7] Add Allwinner A523 message box and XuanTie E906 remoteproc support
Date: Mon, 21 Dec 2026 10:56:54 -0600
Message-ID: <20261221165702.2096171-1-tcmichals@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series adds a driver for the message box of the Allwinner A523,
A527 and T527 (sun55i) and a remoteproc driver for their T-Head XuanTie
E906 RISC-V core, with bindings, DT nodes and KUnit tests.

v3: https://lore.kernel.org/linux-sunxi/20261101185735.762559-1-tcmichals@gmail.com/

Changes in v4 (details in each patch):
  - Message box binding: allwinner,tx-done-irq is dropped; it chose
    driver behaviour, not hardware (Krzysztof, Sashiko).
  - Message box: TX done always uses the receiver bank's write
    interrupt; the 1 ms poll mode is removed. A message for a full FIFO
    is held and written from the write interrupt, so send_data() no
    longer returns -EBUSY and the core never keeps a message it has
    not handed over. The write status is cleared and the interrupt
    armed in the same locked section as the FIFO write, and a channel
    is never re-armed once its shutdown has started (Sashiko).
  - Remoteproc: the vring work takes rproc->lock and runs only while
    the core is running, as stm32 and imx_dsp do; reported on v2 too,
    v3 did not fix it (Sashiko).
  - Remoteproc: the crash interrupt is removed from the driver and the
    binding: the A523 has no line for it (Krzysztof, Sashiko).
  - Remoteproc binding: the memory-region description says why the
    regions are optional (they depend on the firmware, not on the SoC)
    and which layouts are valid: none, or the vring and buffer pool
    first (in DRAM or in an E906 SRAM), then dram and trace, in that
    order. v2 and v3 did not say it (Krzysztof). Note that when the
    vring and buffer pool sit in an E906 SRAM, the DT memory-region
    and vring descriptor addresses are host physical addresses (mapped
    to the E906 address space by the firmware).
  - Both drivers: <linux/mod_devicetable.h> dropped (Uwe).
  - Remoteproc: system sleep is refused unless the core is stopped, no
    boot starts between suspend and resume, a reset error from stop is
    returned, and the vrings of up to four virtio devices can be
    kicked (Sashiko).
  - Remoteproc: depends on PM, as the power domains need it (Sashiko;
    the kernel test robot reported a KUnit build error without it on
    v3). KUnit: __force on the __iomem casts (Sashiko).
  - KUnit: the tests move to drivers/mailbox/tests/ and
    drivers/remoteproc/tests/, and the remoteproc test symbol is renamed
    SUNXI_RPROC_KUNIT_TEST.
  - Both drivers and their tests: lines wrapped to 80 columns where a
    clean break exists.
  - Rebased on next-20261218.

Notes for review:
  - The remap register (0x07010364, PRCM) is shared with the DSP: bit 1
    shares the 512 KiB SRAM A3_2 with the E906's subsystem, bit 0
    belongs to the DSP. The driver maps only this register and
    read-modify-writes bit 1, which is safe while no other Linux driver
    writes it. It can move to a syscon or the R-CCU, or SRAM A3_2 can
    be described through the sunxi SRAM driver (allwinner,sram), if
    preferred.
  - Message box: the mailbox core does not tell a controller when a
    blocking send times out. A message held for a full FIFO can then
    still be sent after the client got -ETIME, and its TX done can
    complete a newer request. Closing this needs a change in the core.
    The remoteproc driver does not block on sends (tx_block is false),
    so it is not affected.
  - System suspend with the E906 running is not supported: sleep would
    cut power to the core and its SRAM, so the driver refuses it with
    -EBUSY until the core is stopped.
    The message box has no PM callbacks, as sun6i-msgbox: the receive
    interrupt enable and the write threshold are set when a channel is
    started (at remoteproc probe), so a sleep state that powers off the
    block would need a resume handler. After suspend to idle with the
    E906 stopped, the E906 starts and exchanges messages; suspend to
    RAM was not tested.
  - Merging: patches 1, 2 and 6 are for the mailbox tree, 3, 4 and 7
    for remoteproc, and 5 for sunxi. Patch 5 needs the bindings in
    patches 1 and 3.

Testing on a Radxa Cubie A5E (A527), Linux 7.1 PREEMPT_RT and PREEMPT
with the same driver and test files:
  - KUnit under UML with DEBUG_SPINLOCK: 66 results from the 60 test
    cases (one case runs 7 parameters), all passed.
  - KUnit on the board, built in and as modules: 35 and 25 test
    cases, all passed.
  - System sleep: refused with the E906 running; with it stopped, a
    real suspend to idle woken by the RTC, then start and 2000 rpmsg
    pings without loss.
  - PREEMPT_RT: rpmsg ping and stress (100k messages, 16 in flight)
    from DDR and SRAM, message box unbind/bind, 100 remoteproc
    stop/start cycles; no errors in dmesg.
    The same with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP: one report, in
    virtio_rpmsg_bus.c and not in these drivers (get_a_tx_buf() takes a
    mutex in a wait_event_interruptible_timeout() condition).
  - Every slab allocation in remoteproc start, stop and probe and in
    message box probe failed once (fail-nth): each error path in these
    drivers unwinds, and the next attempt succeeds.
    In remoteproc probe this also hits a bug in the core: when
    device_add() fails, rproc_add() calls put_device() and drops the
    only reference, so rproc_char_device_remove() then uses the freed
    rproc and the driver's rproc_free() puts it again (kobject_put()
    WARN on a freed kobject). next-20261218 has the same code. A patch
    that removes that put_device() can follow, if wanted.
  - PREEMPT with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP: the same rpmsg,
    unbind/bind and stop/start runs; no lockdep report. Unbinding while
    a program polls an rpmsg endpoint can hit the WARN_ON(!ept) in
    rpmsg_poll(): rpmsg_eptdev_poll() checks eptdev->ept before it
    takes ept_lock.
  - On next-20261218, each patch on its own: W=1 with GCC 16.2 and
    clang 21.1, as modules, no warnings. On 7.1 also built in, and on
    next-20261218 as COMPILE_TEST on 32-bit ARM (clang).
    dt_binding_check clean; dtbs_check (Cubie A5E) introduces no new
    warnings (one pinctrl warning, not from this series, remains).
    checkpatch --strict: only the MAINTAINERS note on 1 and 3 (the
    entries come with the drivers in 2 and 4 and cover those files).
  - sparse (C=2) clean on the new files.

Tools: Claude Code (Anthropic) helped review the code against the v3
comments, write the KUnit tests, run the board tests and draft commit
messages. Every change was reviewed by the author, and all tests above
ran on the author's board.

Thanks to Krzysztof Kozlowski and Uwe Kleine-König for reviewing v3,
and to Krzysztof Kozlowski, Chen-Yu Tsai and Rob Herring for v1 and v2.

Tim Michals (7):
  dt-bindings: mailbox: Add Allwinner A523 message box
  mailbox: sun55i: Add Allwinner A523 message box driver
  dt-bindings: remoteproc: Add Allwinner A523 RISC-V remote processor
  remoteproc: sunxi: Add Allwinner A523 XuanTie E906 driver
  arm64: dts: allwinner: a523: Add message box and remoteproc nodes
  mailbox: sun55i: Add KUnit tests
  remoteproc: sunxi: Add KUnit tests

 .../mailbox/allwinner,sun55i-a523-msgbox.yaml |  136 ++
 .../allwinner,sun55i-a523-rproc.yaml          |  152 ++
 MAINTAINERS                                   |   17 +
 .../arm64/boot/dts/allwinner/sun55i-a523.dtsi |   47 +
 drivers/mailbox/Kconfig                       |   28 +
 drivers/mailbox/Makefile                      |    3 +
 drivers/mailbox/sun55i-msgbox.c               |  607 +++++++
 drivers/mailbox/sun55i-msgbox.h               |   95 ++
 drivers/mailbox/tests/sun55i_msgbox_kunit.c   | 1403 +++++++++++++++++
 drivers/remoteproc/Kconfig                    |   29 +
 drivers/remoteproc/Makefile                   |    2 +
 drivers/remoteproc/sunxi_rproc.c              |  905 +++++++++++
 drivers/remoteproc/sunxi_rproc.h              |  128 ++
 drivers/remoteproc/tests/sunxi_rproc_kunit.c  | 1328 ++++++++++++++++
 14 files changed, 4880 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml
 create mode 100644 Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml
 create mode 100644 drivers/mailbox/sun55i-msgbox.c
 create mode 100644 drivers/mailbox/sun55i-msgbox.h
 create mode 100644 drivers/mailbox/tests/sun55i_msgbox_kunit.c
 create mode 100644 drivers/remoteproc/sunxi_rproc.c
 create mode 100644 drivers/remoteproc/sunxi_rproc.h
 create mode 100644 drivers/remoteproc/tests/sunxi_rproc_kunit.c


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.53.0

