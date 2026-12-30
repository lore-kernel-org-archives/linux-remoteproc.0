Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798643925;
	b=i2kXTukjQSn8e0XM0mY8eh4ajubX9uIXEWtEbtfThefXV0MmRybEVspv2bw+UFWCwLRd
	 gUnKr38HQFLtTNkJZ6Ns78ddJzS8llQWFtpfxY/PURZsWoWUDsJ0X0bhOuckwmSWkLh6H
	 VG99uquPxBHFWj7nMzoWlc34HFDIkRDZAshbQOQgtKg0IsWL625Jf3bS+TyuAyb4a6UVR
	 OnZxVvK3QPDWJ51iOe5KiQgbzdgelliZPrM0CxgEydSIG/7Ju+gRoDa57mVhZhGfPIOQk
	 nxzakdOBI54/DZTfrH1xH3rlJCYzllbWpJ2gEdyxqIJgltU39nVCqFNHBOAxF3dgTsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643925;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=oCIyL/Nw+KgZDTo9rBp8x5h97Nxs3G586TgAhJ7Ur2E=;
	b=Nuq73spCPBJ/cQRB3fp8EyXYbsHiqJV7/uLPDuc7KkrSZYQHSc4RXshS8AdiYuHUZLXZ
	 0MWrn02w3Zs/H2CWijRtKEI8kiG+DYGXkyPI01YIrXpVzs9WYynCEdTmlHH7BXv4N0jpw
	 268X3jZ1C5fbYNMshqWYQR1aYIkhhTRd+qyGcINIrKjuRMPO15RCsoQbFpkDcjtYa/XRQ
	 +KM+e219q/Qbg11Ai50iIKaHobPDtYBfaQDjQpCRVfUEvCXHoPefMyIJYgsqitNEWnzlq
	 GatvwMth+2hoQzIJYQU5Kz/2twuqlTHGYatlnLOCCdDthLEem38l2FN8sgXNZPczZ0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=YmWCKMUj;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=p5FXQEiv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.5
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C24606A68C;
	Wed, 30 Dec 2026 15:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22C24606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=YmWCKMUj;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=p5FXQEiv
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1798643923;
	 b=U9YboxSeWNRDJe11Yw213NUHzHCHJx/mVo78P/aZd3S/hmeE4DDHK7sZ9caR62WaEfIrkIaz1v
	  7F7t4fXCSNcX19DZMQ2IBatId3mMdo+RLfHwKNAXRfkulRUPxbz1LPj+BK7aXhb5i9CxPSTDVX
	  rxJJjuLP8j6kdZ5PKVnIhSMeWyW2x510YRr4GDqGVGBG+MK9BbaF/YKtKOxjAjaycB2TZOPiMs
	  vy6WA9lIP3iEGgtebEmF81Bo5kE7+jfBszu33JsUiW84bse5kQXly/GbDCtN1RbOEnWDec+h2F
	  TeHhKK9+rIDMBeAf1J/7bZfuDaf092fWFOyldbc2YE385A==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1798643923;
	bh=WebkGy7xaCEDSoxJ1HfkkJ8fA4XJ/En72LYJ2UG4NVk=;
	h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:
	  Subject:From:DKIM-Signature:DKIM-Signature;
	b=BXDLeKrgFUm3Pu5/+zhwqkMg7MXNF/qer82tW/fgm6mDiTKyxX+lp6KojG8i1A4UQzhjSnV+Z1
	  K+XjBnM2+NJEt+V6W29dDvZpoEEzbbhH07wT5v0IxeY2ENxaDk7CtOI4EKEU8YjO3jeb9zyGAo
	  eayQzqZJrzu50fM3JsjcwCQM4OzAaki3c5c6CPo574qEY3tDG5dT1cpSXs/KRkt0kbNnZONPS8
	  5eJg5E3EFHWDtpowTmEhz+WhVqvfdGdgPH0w6wPdGrESYodh8QO/9I3ihXqOW1yOv89VgclCb6
	  +qlDTHiqBPDp0A9pzdiHvwwU8QFsWDUlaAYAshXV09x6Cw==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:List-Unsubscribe;
	bh=oCIyL/Nw+KgZDTo9rBp8x5h97Nxs3G586TgAhJ7Ur2E=; b=YmWCKMUjzD5gCoW9Ae6/FdkbZK
	MxyE2WDp8cNi81Qz3zmKdR86LL0VIF7OTGqZ9gakP/L9D29EM+fLx8bMX6NxFiiMj2I+j+/+5M0gN
	H+pcP/L1KQiYvkzgLKyV5UaFR6Xzup8CuM7HUlB6VFzIy+zrk17MurvkVpg7aVIL6ekM=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xivRj-00000002Y1r-47SA;
	Wed, 30 Dec 2026 15:18:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Date:Subject:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=oCIyL/Nw+KgZDTo9rBp8x5h97Nxs3G586TgAhJ7Ur2E=; b=p5FXQEivQpFcMa0oW2KpbXvni/
	FWhU0anUe5+LVkqqHTuhamB8CshRxUP8nhbLYH0qnSZBICsGhrhHot3fky0Jmzslo9AKJ8igP5lhr
	DIQSCZyElMAZjiyFI3RCWsLZESBJMb/wdltyK7xRxt7J4sVlEYmsi5P8JUR1ZqCiNmEI=;
Received: from [87.15.232.140] (port=64769 helo=[10.0.0.1])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xivRe-00000000IDe-3oyW;
	Wed, 30 Dec 2026 15:18:30 +0000
From: Francesco Valla <francesco@valla.it>
Subject: [PATCH 0/2] Use non-blocking mailboxes for i.MX remoteproc IPC
Date: Wed, 30 Dec 2026 16:18:21 +0100
Message-Id: <20261230-imx-mailbox-byvalue-v1-0-91fa9742d547@valla.it>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMTQrCMBAG0KsM37oDTSwp5CriIomjjvRHkrZES
 u8u6vJt3o4iWaXA044smxadJ3gyDSE9wnQX1is8wbbWGXtqWcfKY9AhzpXjewvDKtyb0Lnkepc
 6h4bwynLT+lvPl7/LGp+Slm+F4/gAX8NDXncAAAA=
X-Change-ID: 20261230-imx-mailbox-byvalue-71a46c676c46
To: Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Ming Qian <ming.qian@nxp.com>, 
 Zhou Peng <eagle.zhou@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Shijie Qin <shijie.qin@nxp.com>, Hans Verkuil <hverkuil@kernel.org>, 
 Andrew Davis <afd@ti.com>, Beleswar Padhi <b-padhi@ti.com>
Cc: Peter van der Perk <peter.vanderperk@nxp.com>, 
 linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, 
 linux-remoteproc@vger.kernel.org, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2277; i=francesco@valla.it;
 h=from:subject:message-id; bh=WebkGy7xaCEDSoxJ1HfkkJ8fA4XJ/En72LYJ2UG4NVk=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNmmCvsPWEk8s5Q86ejn1yyqvfbjGlHG3Y0HdYvuai3Kq
 J6+8jBPRykLgxgXg6yYIkvIuhv39sw1/5a2gfERzBxWJpAhDFycAjCREz8Y/uf+umZqdti/ZOFu
 /UP8KTaT+SQDXn4LmjzpVM6jifzvo1MZGQ4c+HHvaoRU9eevL5ycOae8mBBp4JvWsWFyxLtS51+
 zYjkA
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: c1fe0ed0addb907a060a9b81d113f07c
X-AntiAbuse: ID - c1fe0ed0addb907a060a9b81d113f07c
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xivRj-00000002Y1r-47SA-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The imx_rproc driver is currently the only one that uses blocking
mailboxes for remoteproc inter-processor communication. This is fine
for current usecases (i.e., mainly rpmsg), but blocks the introduction
of others (e.g.: virtio-can over remoteproc) that expect their kick
operations not to sleep.

Since the generic i.MX MU already transmits a single u32 per transfer,
align its interface to the omap mailbox driver and transmit and receive
plain u32 values instead of pointers to them. This allows hassle-free
non-blocking operation of the imx_rproc driver without the need to
introduce additional overhead to manage in-flight memory.

An *alternative approach* would be to add an optional mbox_send_u32()
- or even a generic mbox_send_value(size, val) - method for mailbox
controllers and use that for both the imx and omap cases. That would
probably be cleaner, and avoid the 0xFFFFFFFF / MBOX_NO_MSG collision
on 32-bit platforms mentioned in patch 1, at the cost of an additional
API. Let me know if someone (including the TI team) has a preference
here.

Note that patch 2 was submitted with the same goal - but a different
solution - as part of [1]; since then I decided to rework the mailbox
side of things instead of doing allocation in the kick path and thus
sent it as (this) separate series.

Best regards,
Francesco

[1] https://lore.kernel.org/linux-remoteproc/20261102-remoteproc_virtio_map-v2-9-26b300e01c62@valla.it/

Signed-off-by: Francesco Valla <francesco@valla.it>
---
Francesco Valla (2):
      mailbox: imx: pass u32 messages by value on generic MU channels
      remoteproc: imx_rproc: always use non-blocking mailboxes

 drivers/mailbox/imx-mailbox.c             | 18 ++++++--
 drivers/media/platform/amphion/vpu_mbox.c |  9 ++--
 drivers/remoteproc/imx_dsp_rproc.c        | 10 ++---
 drivers/remoteproc/imx_rproc.c            | 70 +++++++++----------------------
 drivers/remoteproc/imx_rproc.h            |  1 -
 include/linux/mailbox/imx-mailbox.h       | 37 ++++++++++++++++
 6 files changed, 79 insertions(+), 66 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261230-imx-mailbox-byvalue-71a46c676c46

Best regards,
--  
Francesco Valla <francesco@valla.it>

