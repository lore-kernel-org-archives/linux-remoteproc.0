Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798504534;
	b=PjqNaUBCqc/e6DVEOIB2Dn9OXRmMqvjsV7B/E2ZESCk4vYF3UVz7xYks246Xx1Z0Zz0x
	 JkzI9uP7Ym57NNIkkwVE8+XdSVME4ei3t8Ybxq3hfCuVAxcephnfowN8CBEvo7eTZP8a0
	 j+pt1vkXLwyDoSbyAFPz635OxkhabsMLlYzxZkSph16TFhM12RzO5e05jM1dg+K30QVKO
	 gcR8QnqvVzRXg6ug8C+oVi8LpyeAw7Mp14sPyvz5sF2Oay1b1xyarfFjBWKEIop3NBIo5
	 N8EGYd9Z4Fy6Gu3oLUS1AcrU7kxfvk/YsmBr+KGrNNtZpS6uQN1TJTYAX0vFiXNR/dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=27YJeTid70+kYVg2DN+Tw58ZssxhiAzg0k+SP+Ef2DQ=;
	b=ojYdsURXYCevqfSpiQJ7oIJoaQMQo1XPtVkHF/LlgM5pkSlQ4STvkFEBYj+5Qo8UZmlL
	 47XgdOHBhtO89eLss8yxKt8ANdpCtFWh8ypfI+GM0enMUxWT+C+ZNuKs5EtxwugFxw0Fj
	 wIkjnyVKs4BRGFBKiJ5wA/13SJY0roDlg4lBvGQ4IwsTcJvrcmdoOPx7wcO3kiZot4vU7
	 d+2Ycbd29CY5jdBTmMz+YsSkxYi0D03zgghkKXePlcSvsgOOt5u6kms0ZpwlmaiN5LO99
	 6z0AAc7cyR6NIvRCdMiwfdq4lX1XEK0BVx6bD488TP6+LOtSl4eAg9Q/2vOMA/1XkrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gO4yaL03;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB53B606A683
	for <linux-remoteproc@vger.kernel.org>; Tue, 29 Dec 2026 00:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB53B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gO4yaL03
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-523d251aaa0so1528283fac.2
        for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 16:35:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798504532; cv=none;
        d=google.com; s=arc-20260327;
        b=pGwOV5qpiP5gBezrM02n0XfuN8zhNdo+kyQuJupTCwujJ3KzE67uFJ+ekq7gEEqB7P
         hZdAqOrSojN6ndZT4Wq2qUQwqHqto7gwlpSosxlB+6vmAPIPYghC33InvOa6vhw9eOE/
         J4FcqN0pXaMA5tSEF18tbuSVz6rNx50EbsNhQD3CjoDzhHHv2HCwAzbiqCy7lZqGovlo
         lJaSbBiP+A4HMz9BGur7YN222+zbu0FbmeqOBNZP5TUuXHurpqkyAZe6EiEfOzXH1DLW
         510rQxq3qN585WGN5s/D1Vpuc1kcevDqRHKldEvY/J3Gs52UqYluwXescfTahGMprafD
         5uqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=27YJeTid70+kYVg2DN+Tw58ZssxhiAzg0k+SP+Ef2DQ=;
        fh=dkLu51VPNRSvp21B1lrX2FKzjBQ2eh4BSN9ZpyqQq8Q=;
        b=qUkIqu+PL46ablUUQyRYDWWUKgrdrnj2BMU1laY019KneHZjSCe8QpKGMlAsrpaq3U
         ar4B0VbU/nvFZmTZWD+D+yAwRfWaGt8Q5ykcNYxxaeFcApJpJDRf9PYV6l3oC1P5qfVd
         lD/8eAoMkc+29IV9e7JV2jNY1tT67a/yEsEE9YH/QY9tujZFaqj5nNBI1Owfzj2NtF5Q
         EgybciYZt0+/1XIaDW2aYHiIeby1tBLRhi8GH6ilvO9W3SUzoZufIak5twwGFVsV4u0z
         r6aDb77gIZPfRbWBLFcbEm/q/A0wlSV/sZCMR522gJzGQrhMK7VKjcDDhgVChDCFVfwY
         s9Hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798504532; x=1799109332; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=27YJeTid70+kYVg2DN+Tw58ZssxhiAzg0k+SP+Ef2DQ=;
        b=gO4yaL03hHOIgUO+6ySMip/PBrNTJSROnUbyo4TGoeeSzyFahrceeSwVaFwjRlifsP
         nkD5YNgxQ6Oq86h5n6ma48uEbMBbdalNQD8fsyWkNvQ5tANO+PtL/elnLTHPZfeRlfil
         JQFkDlWj4e2OFtkXtvpDkmH60V1tHok5CxeA3SwrwcfIyTu57oR15eAyeVoO+fNVcxNS
         aAMAsm3lKatB+RuRb96rvBUtmm841hcz8PKndvVsWUTLYose+CKaF4MKow6RTbztecMt
         tnYMJRlHQvNRqYNvxgG1srvaBrrDZop7YRHRa8hlB/BWKzioYP9S+Xe7n9XzyW9310JT
         1kcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798504532; x=1799109332;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=27YJeTid70+kYVg2DN+Tw58ZssxhiAzg0k+SP+Ef2DQ=;
        b=uv+YNqoWmGO+3sqNB6UV5iyruD78TAYDGQK8muhkmpKF5llYnlN9ipY058tm+QGOZD
         1k2RpDkc7e3t5mCWhL1xBrv5OOQdwrENN7A4FddmkkXD3MRqRZom4cDACjJ544bHgRZh
         PTiexr6roMFrMF951Xgb+X/w2ZphUc2ktpyLvPKi4lTaKkdHgYewAoD3yj6k8AlIKik1
         yoBKfSo7z5UeQLVRAelYKzY56KCmtjMJ8QdeHlMY7rcyiAV2iDPNIpRDHR4BtVd1bbU3
         civl9w9oMLmIvSyK2eneosDldN9VCjBzrU3k1zg7GvPf+EsrKNsptS/vuHO8AiPGq4nP
         i2Ug==
X-Forwarded-Encrypted: i=1; AL+hErFPWcbr6ZMDf5ssli29ugZBG0Zvh85EOBSYP+iAX2ijnlobnJqMvLjgyGajskzSSryhQE/pmEQkljA2MVYEeQHy@vger.kernel.org
X-Gm-Message-State: AB4q+uG3esvTz4oiy9BYrstmUPSEIbThbHq4XWGhEClND3Ryqq4Sp62j
	dzGhzDVGqc6sEoIJy2mY94gwi3r9huOx1J2Tu8/JcJbAQyr+qUiOtYeBI3F4dZcyARAXwitv2Qt
	25cGGIdcJvv+KrKbSZT5yC3+jveRGMHI=
X-Gm-Gg: AZFdTZd2XEuowq1/AjOJSsgNfZ/thfz2+4Lw82TTVn0VDhX8dOCab/m0sLcTBcv4uIM
	BTrsB33SN8vzV5ms3rdbDl1M5m1lYYcuWHCGxTk7BdKqrxzzNuRiZB+592atJfCYibNLSarjwtw
	Btiez54CnrHece7s9uBJpDfYbUefoEzgq/l4eqqZZ4jDKEDkKpUIDfgGUABmONRi4bvupxjJcZ/
	YI801OEa1upS0ZX7tvDQylZz/t9USPsyE2YD8/M4A2BJ0vUKcbB/Am8nIlkAtQhHrhxlt0JMujE
	pco2Fb+XXuR4NvPREKtrQInwWYdexeqHIPNR7nJbIAdXr3wd7w+1fyRAsN9qmHRHygrnMgXxdIk
	4r8U9l+96ZZUTrNb8E0+tss6PZKedrLd7upltNS86lg5y8QHstvJSbbRGnWRFZBW+4Fj8uKQ30U
	eM9VHZQdTpj0voCFO/Mg==
X-Received: by 2002:a05:6870:4299:20b0:524:e61c:79ad with SMTP id
 586e51a60fabf-524e63affa8mr6590319fac.60.1798504531595; Mon, 28 Dec 2026
 16:35:31 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221165702.2096171-1-tcmichals@gmail.com> <20261221165702.2096171-3-tcmichals@gmail.com>
In-Reply-To: <20261221165702.2096171-3-tcmichals@gmail.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Mon, 28 Dec 2026 19:35:19 -0500
X-Gm-Features: Aa3M54qK0iiJVrnvx5soG6NM9bhbpxY9jR1x3A9LxIgGKQ6BPdc8DggPi6l9EEA
Message-ID: <CABb+yY0HEZatzjgBWXNKxQpayPECfpxSBN4oZXPo8rJFx5jb1Q@mail.gmail.com>
Subject: Re: [PATCH v4 2/7] mailbox: sun55i: Add Allwinner A523 message box driver
To: Tim Michals <tcmichals@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier <mathieu.poirier@linaro.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	linux-sunxi@lists.linux.dev, linux-remoteproc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 10:57=E2=80=AFAM Tim Michals <tcmichals@gmail.com> =
wrote:
>
> Add a mailbox controller driver for the sun55i message box. Linux uses
> the Cortex-A55 host bank, which has 12 channels: 0-3 reach the CPUS,
> 4-7 the HiFi4 DSP and 8-11 the XuanTie E906.
>
> A message is sent by writing the remote processor's FIFO for the
> channel. Messages for the host raise the host bank interrupt; the
> handler drains each FIFO under the controller lock, bounded by the FIFO
> depth, clears the pending status, and delivers the messages after
> dropping the lock, so a client may send from its rx callback.
>
> TX done is signalled by the receiver bank's write interrupt, which is
> armed after every send and fires once the FIFO has room. A full FIFO is
> never written: send_data() holds the message and the write interrupt
> handler writes it once a slot is free. A remote bank's write interrupt
> is requested while a channel to that bank is started.
>
> Clocks and shared resets are enabled for all four banks, since the host
> writes into and reads status from remote banks; an unclocked bank drops
> writes; the shared resets are deasserted at probe and never asserted.
>
> Based on the vendor sunxi-msgbox driver by Allwinner Technology Co.,
> Ltd.
>
> Signed-off-by: Tim Michals <tcmichals@gmail.com>
>
> ---
> Changes in v4:
> - TX done always uses the receiver bank's write interrupt; the poll
>   mode, last_tx_done() and allwinner,tx-done-irq are removed
>   (Krzysztof, Sashiko)
> - A message for a full FIFO is held and send_data() returns 0; the
>   write interrupt handler writes it, which completes it. Returning
>   -EBUSY left the message queued in the core with no active request,
>   so a blocking send that timed out left its pointer behind (Sashiko)
> - The latched write status is cleared and the interrupt armed in the
>   same locked section as the FIFO write, so a stale status cannot
>   complete a message while the FIFO is full (Sashiko)
> - shutdown() marks the channel under the lock and send_data() refuses
>   it from then on (-ESHUTDOWN), so the write interrupt is never re-armed
>   after shutdown() has started (Sashiko)
> - The shared resets are deasserted one by one: the array helper asserts
>   the earlier ones again if a later one fails
> - Drop <linux/mod_devicetable.h> (Uwe)
>
> Changes in v3:
> - Enable the bus clocks and resets of all four banks: the host writes
>   into the remote banks, and an unclocked bank drops the writes
> - Interrupt handler: drain the FIFO, then clear the pending bit. The
>   hardware ignores the clear while the FIFO is not empty, so clearing
>   first raised a second interrupt for every message
> - last_tx_done() reports done while the receiver's FIFO has room
>   (count < 8), and send_data() never writes a full FIFO: in timer mode
>   it holds the message and last_tx_done() writes it once a slot is
>   free (the core polls only after a successful send). Sashiko flagged
>   "< FIFO_MAX" on v2 and v2 changed to count =3D=3D 0; that made every
>   queued kick wait for the 1 ms poll. A kick is a doorbell and the data
>   is in shared memory, so it is done once the FIFO has taken it
> - Optional TX done by the receiver bank's write interrupt
>   (allwinner,tx-done-irq)
> - Request only the host bank interrupt unless tx-done-irq is set; no
>   array sized from the DT (Sashiko)
> - Handler drains under the controller lock, bounded by the FIFO depth
>   (Sashiko), and delivers outside it; shutdown() synchronizes with it
> - Startup and shutdown share one bounded flush
> - The host's write IRQs are disarmed at probe, and again in shutdown()
>   once a running TX-done handler has finished
> - Register access goes through sun55i_msgbox_readl()/_writel() so the
>   KUnit tests can model the hardware
> - Timer mode: send_data() and last_tx_done() check and write the FIFO
>   under the controller lock, so the poll timer writing a held message
>   and a new send cannot overfill it
> - A held message whose blocking send timed out is dropped at the next
>   send instead of being written after it
> - probe() sets the channels up before requesting the interrupt (the
>   handler walks them); devm_mutex_init()
> - probe() requires four clocks and four resets; the interrupts are
>   looked up by name; the TX-done lines are kept per remote bank and
>   named after it (-cpus, -dsp, -rv)
> - The receive handler reads each port's enable and status once
> - Allwinner's copyright line: the register definitions come from the
>   vendor driver
> - The shared reset is deasserted at probe and never asserted, as in
>   sun6i-msgbox: the other banks carry traffic between the other
>   processors
> - sun60i/A733 support dropped from this series
> ---
>  MAINTAINERS                     |   7 +
>  drivers/mailbox/Kconfig         |  12 +
>  drivers/mailbox/Makefile        |   2 +
>  drivers/mailbox/sun55i-msgbox.c | 607 ++++++++++++++++++++++++++++++++
>  drivers/mailbox/sun55i-msgbox.h |  95 +++++
>  5 files changed, 723 insertions(+)
>  create mode 100644 drivers/mailbox/sun55i-msgbox.c
>  create mode 100644 drivers/mailbox/sun55i-msgbox.h
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 006c0f8075d1..433aba71209f 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -990,6 +990,13 @@ S: Maintained
>  F:     Documentation/devicetree/bindings/hwlock/allwinner,sun6i-a31-hwsp=
inlock.yaml
>  F:     drivers/hwspinlock/sun6i_hwspinlock.c
>
> +ALLWINNER SUN55I MESSAGE BOX DRIVER
> +M:     Tim Michals <tcmichals@gmail.com>
> +L:     linux-sunxi@lists.linux.dev
> +S:     Maintained
> +F:     Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-m=
sgbox.yaml
> +F:     drivers/mailbox/sun55i*
> +
>  ALLWINNER THERMAL DRIVER
>  M:     Vasily Khoruzhick <anarsoul@gmail.com>
>  M:     Yangtao Li <tiny.windzz@gmail.com>
> diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
> index cd51b05b9ff3..552c4e3e1dd5 100644
> --- a/drivers/mailbox/Kconfig
> +++ b/drivers/mailbox/Kconfig
> @@ -356,6 +356,18 @@ config SUN6I_MSGBOX
>           various Allwinner SoCs. This mailbox is used for communication
>           between the application CPUs and the power management coprocess=
or.
>
> +config SUN55I_MSGBOX
> +       tristate "Allwinner A523 Message Box"
> +       depends on ARCH_SUNXI || COMPILE_TEST
> +       help
> +         Mailbox driver for the message box in Allwinner A523, A527 and =
T527
> +         (sun55i) SoCs. It provides 12 hardware FIFO channels between th=
e
> +         Cortex-A55 host and the CPUS, HiFi4 DSP and XuanTie E906 RISC-V
> +         processors.
> +
> +         To compile this driver as a module, choose M here: the module w=
ill
> +         be called sun55i-msgbox.
> +
>  config SPRD_MBOX
>         tristate "Spreadtrum Mailbox"
>         depends on ARCH_SPRD || COMPILE_TEST
> diff --git a/drivers/mailbox/Makefile b/drivers/mailbox/Makefile
> index e6c69e331003..abef0f5e65c4 100644
> --- a/drivers/mailbox/Makefile
> +++ b/drivers/mailbox/Makefile
> @@ -74,6 +74,8 @@ obj-$(CONFIG_ZYNQMP_IPI_MBOX) +=3D zynqmp-ipi-mailbox.o
>
>  obj-$(CONFIG_SUN6I_MSGBOX)     +=3D sun6i-msgbox.o
>
> +obj-$(CONFIG_SUN55I_MSGBOX)    +=3D sun55i-msgbox.o
> +
>  obj-$(CONFIG_SPRD_MBOX)                +=3D sprd-mailbox.o
>
>  obj-$(CONFIG_QCOM_CPUCP_MBOX)  +=3D qcom-cpucp-mbox.o
> diff --git a/drivers/mailbox/sun55i-msgbox.c b/drivers/mailbox/sun55i-msg=
box.c
> new file mode 100644
> index 000000000000..6aaccc865f1b
> --- /dev/null
> +++ b/drivers/mailbox/sun55i-msgbox.c
> @@ -0,0 +1,607 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Allwinner sun55i (A523) Message Box driver
> + *
> + * Copyright (C) 2020-2023 Allwinner Technology Co., Ltd.
> + * Copyright (C) 2026 Tim Michals <tcmichals@gmail.com>
> + * Based on vendor sunxi-msgbox driver by Allwinner Technology Co., Ltd.
> + */
> +
> +#include <kunit/static_stub.h>
> +#include <kunit/visibility.h>
> +#include <linux/bitops.h>
> +#include <linux/clk.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/interrupt.h>
> +#include <linux/io.h>
> +#include <linux/limits.h>
> +#include <linux/lockdep.h>
> +#include <linux/mailbox_controller.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>
> +#include <linux/reset.h>
> +#include <linux/spinlock.h>
> +#include <linux/string.h>
> +
> +#include "sun55i-msgbox.h"
> +
> +/*
> + * Hardware routing table for the Cortex-A55 host (bank SUN55I_PROC_ARM)=
. The
> + * name is the remote bank's entry in "interrupt-names".
> + *   local_n =3D 0 -> CPUS (remote_n =3D 0) -> channels 0..3
> + *   local_n =3D 1 -> DSP  (remote_n =3D 0) -> channels 4..7
> + *   local_n =3D 2 -> RV   (remote_n =3D 2) -> channels 8..11
> + */
> +static const struct sun55i_route sun55i_msgbox_routes[SUN55I_NUM_ROUTES]=
 =3D {
> +       [0] =3D { .remote_id =3D SUN55I_PROC_CPUS, .remote_n =3D 0, .name=
 =3D "cpus" },
> +       [1] =3D { .remote_id =3D SUN55I_PROC_DSP,  .remote_n =3D 0, .name=
 =3D "dsp" },
> +       [2] =3D { .remote_id =3D SUN55I_PROC_RV,   .remote_n =3D 2, .name=
 =3D "rv" },
> +};
> +
> +static inline struct sun55i_msgbox *to_sun55i_msgbox(struct mbox_chan *c=
han)
> +{
> +       return chan->con_priv;
> +}
> +
> +/* All register access goes through these, so KUnit can model the hardwa=
re */
> +VISIBLE_IF_KUNIT
> +u32 sun55i_msgbox_readl(void __iomem *addr)
> +{
> +       KUNIT_STATIC_STUB_REDIRECT(sun55i_msgbox_readl, addr);
> +       return readl(addr);
> +}
> +EXPORT_SYMBOL_IF_KUNIT(sun55i_msgbox_readl);
> +
> +VISIBLE_IF_KUNIT
> +void sun55i_msgbox_writel(u32 val, void __iomem *addr)
> +{
> +       KUNIT_STATIC_STUB_REDIRECT(sun55i_msgbox_writel, val, addr);
> +       writel(val, addr);
> +}
> +EXPORT_SYMBOL_IF_KUNIT(sun55i_msgbox_writel);
> +
> +/* @chan_idx comes from the core, which only passes its own channels */
> +VISIBLE_IF_KUNIT
> +void sun55i_msgbox_chan_to_route(int chan_idx, int *local_n, int *p,
> +                                int *remote_id, int *remote_n)
> +{
> +       *local_n =3D chan_idx / SUN55I_CHANS_PER_PROC;
> +       *p =3D chan_idx % SUN55I_CHANS_PER_PROC;
> +       *remote_id =3D sun55i_msgbox_routes[*local_n].remote_id;
> +       *remote_n =3D sun55i_msgbox_routes[*local_n].remote_n;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(sun55i_msgbox_chan_to_route);
> +

I am not sure the driver is complicated enough to warrant the bloat
coming from KUnit tests; ~1400 lines of mocked-register tests for a
straightforward 600-line driver.
So please get rid of anything KUnit tests here.


> +/*
> + * Read what is queued for the host on one channel (at most FIFO_MAX, so=
 a
> + * runaway remote cannot lock up the CPU) into @msgs, then clear its pen=
ding
> + * bit.
> + * Returns the number of messages read.
> + */
> +static int sun55i_msgbox_rx_drain(struct sun55i_msgbox *mbox, int local_=
n,
> +                                 int p, u32 *msgs)
> +{
> +       void __iomem *base =3D mbox->regs[SUN55I_PROC_ARM];
> +       int count =3D 0;
> +
> +       lockdep_assert_held(&mbox->lock);
> +
> +       while (count < SUN55I_FIFO_MAX &&
> +              (sun55i_msgbox_readl(base +
> +                                   SUN55I_MSGBOX_MSG_STATUS(local_n, p))=
 &
> +               SUN55I_MSGBOX_MSG_NUM_MASK))
> +               msgs[count++] =3D sun55i_msgbox_readl(base + SUN55I_MSGBO=
X_MSG_FIFO(local_n, p));
> +
> +       /*
> +        * The pending bit follows "FIFO not empty": the hardware ignores=
 the
> +        * clear while a message is still waiting. Clearing it before the=
 drain
> +        * left it set and raised a second interrupt for every message. A
> +        * message that arrives after this clear sets it again.
> +        */
> +       sun55i_msgbox_writel(SUN55I_MSGBOX_RD_IRQ_PEND_BIT(p),
> +                            base + SUN55I_MSGBOX_READ_IRQ_STATUS(local_n=
));
> +
> +       return count;
> +}
> +
> +VISIBLE_IF_KUNIT
> +irqreturn_t sun55i_msgbox_irq(int irq, void *dev_id)
> +{
> +       struct sun55i_msgbox *mbox =3D dev_id;
> +       void __iomem *base =3D mbox->regs[SUN55I_PROC_ARM];
> +       u32 msgs[SUN55I_CHANS_PER_PROC][SUN55I_FIFO_MAX];
> +       int count[SUN55I_CHANS_PER_PROC];
> +       irqreturn_t ret =3D IRQ_NONE;
> +       int local_n, p, i;
> +
> +       for (local_n =3D 0; local_n < SUN55I_NUM_ROUTES; local_n++) {
> +               struct mbox_chan *chans =3D
> +                       &mbox->controller.chans[local_n * SUN55I_CHANS_PE=
R_PROC];
> +               unsigned long flags;
> +               u32 pending;
> +
> +               spin_lock_irqsave(&mbox->lock, flags);
> +               pending =3D sun55i_msgbox_readl(base + SUN55I_MSGBOX_READ=
_IRQ_ENABLE(local_n)) &
> +                         sun55i_msgbox_readl(base + SUN55I_MSGBOX_READ_I=
RQ_STATUS(local_n));
> +               for (p =3D 0; p < SUN55I_CHANS_PER_PROC; p++)
> +                       count[p] =3D pending & SUN55I_MSGBOX_RD_IRQ_PEND_=
BIT(p) ?
> +                                  sun55i_msgbox_rx_drain(mbox, local_n, =
p, msgs[p]) : -1;
> +               spin_unlock_irqrestore(&mbox->lock, flags);
> +
> +               /*
> +                * Outside the lock: a client may send from its rx callba=
ck,
> +                * and send_data() takes the lock. shutdown() waits for t=
his
> +                * handler before the channel goes away.
> +                */
> +               for (p =3D 0; p < SUN55I_CHANS_PER_PROC; p++) {
> +                       if (count[p] < 0)
> +                               continue;
> +                       for (i =3D 0; i < count[p]; i++)
> +                               mbox_chan_received_data(&chans[p], &msgs[=
p][i]);
> +                       ret =3D IRQ_HANDLED;
> +               }
> +       }
> +
> +       return ret;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(sun55i_msgbox_irq);
> +
> +static u32 sun55i_msgbox_tx_count(struct sun55i_msgbox *mbox, int remote=
_id,
> +                                 int remote_n, int p)
> +{
> +       return sun55i_msgbox_readl(mbox->regs[remote_id] +
> +                                  SUN55I_MSGBOX_MSG_STATUS(remote_n, p))=
 &
> +              SUN55I_MSGBOX_MSG_NUM_MASK;
> +}
> +
> +/*
> + * The write IRQ of a channel lives in the receiver's bank and is raised=
 while
> + * at least one FIFO slot is free (level). It is enabled after every sen=
d: it
> + * fires at once if the FIFO still has room, or when the receiver reads =
a
> + * message, and the handler disables it again.
> + *
> + * The status bit is latched: it stays set after the FIFO fills up again=
 until
> + * it is cleared, and the clear only takes while no slot is free. Clear =
it
> + * before enabling, so a stale bit does not fire at once; if a slot has =
been
> + * freed meanwhile the clear is ignored and the IRQ fires, as it should.
> + */
> +static void __sun55i_msgbox_tx_irq_enable(struct sun55i_msgbox *mbox,
> +                                         int remote_id, int remote_n, in=
t p,
> +                                         bool enable)
> +{
> +       void __iomem *base =3D mbox->regs[remote_id];
> +       void __iomem *reg =3D base + SUN55I_MSGBOX_WRITE_IRQ_ENABLE(remot=
e_n);
> +       u32 val;
> +
> +       lockdep_assert_held(&mbox->lock);
> +
> +       val =3D sun55i_msgbox_readl(reg);
> +       if (enable) {
> +               sun55i_msgbox_writel(SUN55I_MSGBOX_WR_IRQ_PEND_BIT(p),
> +                                    base + SUN55I_MSGBOX_WRITE_IRQ_STATU=
S(remote_n));
> +               val |=3D SUN55I_MSGBOX_WR_IRQ_EN_BIT(p);
> +       } else {
> +               val &=3D ~SUN55I_MSGBOX_WR_IRQ_EN_BIT(p);
> +       }
> +       sun55i_msgbox_writel(val, reg);
> +}
> +
> +VISIBLE_IF_KUNIT
> +irqreturn_t sun55i_msgbox_tx_irq(int irq, void *dev_id)
> +{
> +       struct sun55i_tx_irq *tx =3D dev_id;
> +       struct sun55i_msgbox *mbox =3D tx->mbox;
> +       const struct sun55i_route *route =3D &sun55i_msgbox_routes[tx->lo=
cal_n];
> +       void __iomem *base =3D mbox->regs[route->remote_id];
> +       struct mbox_chan *chans =3D
> +               &mbox->controller.chans[tx->local_n * SUN55I_CHANS_PER_PR=
OC];
> +       unsigned long flags, done =3D 0;
> +       u32 en, pend;
> +       int p;
> +
> +       spin_lock_irqsave(&mbox->lock, flags);
> +
> +       en =3D sun55i_msgbox_readl(base + SUN55I_MSGBOX_WRITE_IRQ_ENABLE(=
route->remote_n));
> +       pend =3D sun55i_msgbox_readl(base + SUN55I_MSGBOX_WRITE_IRQ_STATU=
S(route->remote_n));
> +
> +       for (p =3D 0; p < SUN55I_CHANS_PER_PROC; p++) {
> +               int n =3D tx->local_n * SUN55I_CHANS_PER_PROC + p;
> +
> +               if (!(en & pend & SUN55I_MSGBOX_WR_IRQ_PEND_BIT(p)))
> +                       continue;
> +
> +               /*
> +                * A message held because the FIFO was full goes in now, =
which
> +                * completes it. The FIFO may be full again; send_data() =
holds
> +                * the next message if so.
> +                */
> +               if (test_and_clear_bit(n, &mbox->tx_held))
> +                       sun55i_msgbox_writel(mbox->tx_held_msg[n],
> +                                            base + SUN55I_MSGBOX_MSG_FIF=
O(route->remote_n, p));
> +
> +               /* Level: mask it before acking */
> +               en &=3D ~SUN55I_MSGBOX_WR_IRQ_EN_BIT(p);
> +               sun55i_msgbox_writel(en, base + SUN55I_MSGBOX_WRITE_IRQ_E=
NABLE(route->remote_n));
> +               sun55i_msgbox_writel(SUN55I_MSGBOX_WR_IRQ_PEND_BIT(p),
> +                                    base + SUN55I_MSGBOX_WRITE_IRQ_STATU=
S(route->remote_n));
> +               __set_bit(p, &done);
> +       }
> +
> +       spin_unlock_irqrestore(&mbox->lock, flags);
> +
> +       /*
> +        * Outside the lock: txdone submits the next message (send_data).
> +        *
> +        * The core does not tell the driver when a blocking send times o=
ut,
> +        * so a message held for a full FIFO may still be written after i=
ts
> +        * sender got -ETIME, and this txdone may then complete whichever
> +        * request is active. Clients that do not block (tx_block =3D fal=
se),
> +        * such as a remoteproc kick, are not affected: a kick is a doorb=
ell
> +        * and the data is in shared memory.
> +        */
> +       for_each_set_bit(p, &done, SUN55I_CHANS_PER_PROC)
> +               mbox_chan_txdone(&chans[p], 0);
> +
> +       return done ? IRQ_HANDLED : IRQ_NONE;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(sun55i_msgbox_tx_irq);
> +
> +/*
> + * A route's TX-done line is requested while at least one channel on it =
is
> + * started, so lines of banks nobody talks to stay free.
> + */
> +static int sun55i_msgbox_tx_irq_get(struct sun55i_msgbox *mbox, int loca=
l_n)
> +{
> +       struct sun55i_tx_irq *tx =3D &mbox->tx_irqs[local_n];
> +       int ret =3D 0;
> +
> +       mutex_lock(&mbox->tx_irq_lock);
> +       if (!tx->users) {
> +               ret =3D request_irq(tx->irq, sun55i_msgbox_tx_irq, 0,
> +                                 tx->name, tx);
> +               if (ret)
> +                       dev_err(mbox->controller.dev,
> +                               "failed to request %s: %d\n", tx->name, r=
et);
> +       }
> +       if (!ret)
> +               tx->users++;
> +       mutex_unlock(&mbox->tx_irq_lock);
> +
> +       return ret;
> +}
> +
> +static void sun55i_msgbox_tx_irq_put(struct sun55i_msgbox *mbox, int loc=
al_n)
> +{
> +       struct sun55i_tx_irq *tx =3D &mbox->tx_irqs[local_n];
> +
> +       mutex_lock(&mbox->tx_irq_lock);
> +       if (!--tx->users) {
> +               free_irq(tx->irq, tx);
> +       } else {
> +               /* The line stays in use: let a running handler finish */
> +               synchronize_irq(tx->irq);
> +       }
> +       mutex_unlock(&mbox->tx_irq_lock);
> +}
> +
> +static int sun55i_msgbox_send_data(struct mbox_chan *chan, void *data)
> +{
> +       struct sun55i_msgbox *mbox =3D to_sun55i_msgbox(chan);
> +       int n =3D chan - mbox->controller.chans;
> +       int local_n, p, remote_id, remote_n;
> +       unsigned long flags;
> +       u32 msg =3D 0;
> +       bool full;
> +
> +       if (data)
> +               memcpy(&msg, data, sizeof(msg));
> +
> +       sun55i_msgbox_chan_to_route(n, &local_n, &p, &remote_id, &remote_=
n);
> +
> +       spin_lock_irqsave(&mbox->lock, flags);
> +
> +       if (test_bit(n, &mbox->shutting_down)) {
> +               spin_unlock_irqrestore(&mbox->lock, flags);
> +               return -ESHUTDOWN;
> +       }
> +
> +       /*
> +        * The core calls send_data() only with no request active, so a m=
essage
> +        * still held here is one it gave up on (a blocking send timed ou=
t):
> +        * drop it rather than send it after this newer one.
> +        */
> +       __clear_bit(n, &mbox->tx_held);
> +
> +       /*
> +        * Writing a full FIFO corrupts its count, so never do it. If ful=
l,
> +        * hold the message and arm the write IRQ to send it once a slot =
frees.
> +        * Returning 0 ensures the mailbox core tracks active_req and doe=
s not
> +        * leave dangling pointers in msg_data.
> +        */
> +       full =3D sun55i_msgbox_tx_count(mbox, remote_id, remote_n, p) >=
=3D SUN55I_FIFO_MAX;
> +       if (!full) {
> +               sun55i_msgbox_writel(msg, mbox->regs[remote_id] +
> +                                    SUN55I_MSGBOX_MSG_FIFO(remote_n, p))=
;
> +       } else {
> +               mbox->tx_held_msg[n] =3D msg;
> +               __set_bit(n, &mbox->tx_held);
> +       }
> +
> +       /*
> +        * Clear latched status and arm the write IRQ in the same lock se=
ction
> +        * as the FIFO write, preventing a race with tx_irq on another CP=
U.
> +        */
> +       __sun55i_msgbox_tx_irq_enable(mbox, remote_id, remote_n, p, true)=
;
> +
> +       spin_unlock_irqrestore(&mbox->lock, flags);
> +
> +       return 0;
> +}
> +
> +static int sun55i_msgbox_startup(struct mbox_chan *chan)
> +{
> +       struct sun55i_msgbox *mbox =3D to_sun55i_msgbox(chan);
> +       void __iomem *base =3D mbox->regs[SUN55I_PROC_ARM];
> +       int n =3D chan - mbox->controller.chans;
> +       int local_n, p, remote_id, remote_n;
> +       u32 stale[SUN55I_FIFO_MAX];
> +       unsigned long flags;
> +       u32 val;
> +       int ret;
> +
> +       sun55i_msgbox_chan_to_route(n, &local_n, &p, &remote_id, &remote_=
n);
> +
> +       /*
> +        * Get the TX-done line before the receive IRQ is enabled: on fai=
lure
> +        * the core clears chan->cl, which a receive handler must not be =
using.
> +        */
> +       sun55i_msgbox_writel(SUN55I_MSGBOX_WR_IRQ_THR_ONE_FREE, mbox->reg=
s[remote_id] +
> +                            SUN55I_MSGBOX_WRITE_IRQ_THRESHOLD(remote_n, =
p));
> +
> +       ret =3D sun55i_msgbox_tx_irq_get(mbox, local_n);
>
Why not request the TX IRQs once in probe() instead of refcounting them?

> +       if (ret)
> +               return ret;
> +       set_bit(n, &mbox->tx_irq_held);
> +
> +       /* Drop stale receive data, then enable the receive IRQ */
> +       spin_lock_irqsave(&mbox->lock, flags);
> +       clear_bit(n, &mbox->shutting_down);
> +       sun55i_msgbox_rx_drain(mbox, local_n, p, stale);
> +       val =3D sun55i_msgbox_readl(base +
> +                                 SUN55I_MSGBOX_READ_IRQ_ENABLE(local_n))=
;
> +       val |=3D SUN55I_MSGBOX_RD_IRQ_EN_BIT(p);
> +       sun55i_msgbox_writel(val,
> +                            base + SUN55I_MSGBOX_READ_IRQ_ENABLE(local_n=
));
> +       spin_unlock_irqrestore(&mbox->lock, flags);
> +
> +       return 0;
> +}
> +
> +static void sun55i_msgbox_shutdown(struct mbox_chan *chan)
> +{
> +       struct sun55i_msgbox *mbox =3D to_sun55i_msgbox(chan);
> +       void __iomem *base =3D mbox->regs[SUN55I_PROC_ARM];
> +       int n =3D chan - mbox->controller.chans;
> +       int local_n, p, remote_id, remote_n;
> +       u32 stale[SUN55I_FIFO_MAX];
> +       unsigned long flags;
> +       u32 val;
> +
> +       sun55i_msgbox_chan_to_route(n, &local_n, &p, &remote_id, &remote_=
n);
> +
> +       /*
> +        * Mark channel shutting down under lock so concurrent send_data(=
)
> +        * cannot re-arm the write IRQ. Drop held messages and disable bo=
th
> +        * read and write IRQs.
> +        */
> +       spin_lock_irqsave(&mbox->lock, flags);
> +       set_bit(n, &mbox->shutting_down);
> +       val =3D sun55i_msgbox_readl(base +
> +                                 SUN55I_MSGBOX_READ_IRQ_ENABLE(local_n))=
;
> +       val &=3D ~SUN55I_MSGBOX_RD_IRQ_EN_BIT(p);
> +       sun55i_msgbox_writel(val,
> +                            base + SUN55I_MSGBOX_READ_IRQ_ENABLE(local_n=
));
> +       __clear_bit(n, &mbox->tx_held);
> +       __sun55i_msgbox_tx_irq_enable(mbox, remote_id, remote_n, p, false=
);
> +       spin_unlock_irqrestore(&mbox->lock, flags);
> +
> +       /* The handler delivers outside the lock: let it finish */
> +       synchronize_irq(mbox->irq);
> +
> +       /* Release the line only if this channel's startup() got it */
> +       if (test_and_clear_bit(n, &mbox->tx_irq_held))
> +               sun55i_msgbox_tx_irq_put(mbox, local_n);
> +
> +       /* Drop what arrived meanwhile */
> +       spin_lock_irqsave(&mbox->lock, flags);
> +       sun55i_msgbox_rx_drain(mbox, local_n, p, stale);
> +       spin_unlock_irqrestore(&mbox->lock, flags);
> +}
> +
> +static bool sun55i_msgbox_peek_data(struct mbox_chan *chan)
> +{
> +       struct sun55i_msgbox *mbox =3D to_sun55i_msgbox(chan);
> +       int n =3D chan - mbox->controller.chans;
> +       int local_n, p, remote_id, remote_n;
> +
> +       sun55i_msgbox_chan_to_route(n, &local_n, &p, &remote_id, &remote_=
n);
> +
> +       return sun55i_msgbox_readl(mbox->regs[SUN55I_PROC_ARM] +
> +                                  SUN55I_MSGBOX_MSG_STATUS(local_n, p)) =
&
> +              SUN55I_MSGBOX_MSG_NUM_MASK;
> +}
> +
> +VISIBLE_IF_KUNIT
> +const struct mbox_chan_ops sun55i_msgbox_chan_ops =3D {
> +       .send_data    =3D sun55i_msgbox_send_data,
> +       .startup      =3D sun55i_msgbox_startup,
> +       .shutdown     =3D sun55i_msgbox_shutdown,
> +       .peek_data    =3D sun55i_msgbox_peek_data,
> +};
> +EXPORT_SYMBOL_IF_KUNIT(sun55i_msgbox_chan_ops);
> +
> +static int sun55i_msgbox_probe(struct platform_device *pdev)
> +{
> +       struct device *dev =3D &pdev->dev;
> +       struct clk_bulk_data *clks;
> +       struct reset_control *rst;
> +       struct mbox_chan *chans;
> +       struct sun55i_msgbox *mbox;
> +       int i, ret, irq, local_n;
> +
> +       mbox =3D devm_kzalloc(dev, sizeof(*mbox), GFP_KERNEL);
> +       if (!mbox)
> +               return -ENOMEM;
> +
> +       spin_lock_init(&mbox->lock);
> +       ret =3D devm_mutex_init(dev, &mbox->tx_irq_lock);
> +       if (ret)
> +               return ret;
> +
> +       chans =3D devm_kcalloc(dev, SUN55I_NUM_CHANS, sizeof(*chans), GFP=
_KERNEL);
>
   Why not  embed chans[] in struct sun55i_msgbox?


> +       if (!chans)
> +               return -ENOMEM;
> +
> +       for (i =3D 0; i < SUN55I_NUM_CHANS; i++)
> +               chans[i].con_priv =3D mbox;
> +
> +       /* The interrupt handler walks the channels: set them up before i=
t */
> +       mbox->controller.dev =3D dev;
> +       mbox->controller.ops =3D &sun55i_msgbox_chan_ops;
> +       mbox->controller.chans =3D chans;
> +       mbox->controller.num_chans =3D SUN55I_NUM_CHANS;
> +
> +       for (i =3D 0; i < SUN55I_MAX_PROCESSORS; i++) {
> +               mbox->regs[i] =3D devm_platform_ioremap_resource(pdev, i)=
;
> +               if (IS_ERR(mbox->regs[i]))
> +                       return dev_err_probe(dev, PTR_ERR(mbox->regs[i]),
> +                                            "failed to map resource %d\n=
", i);
> +       }
> +
> +       /*
> +        * Every bank has its own bus clock and reset. The host writes me=
ssages
> +        * into the remote banks and reads their FIFO status, so all of t=
hem
> +        * must be clocked and out of reset; an unclocked bank drops writ=
es and
> +        * reads back as zero. A DT missing one would fail silently, so c=
heck.
> +        */
> +       ret =3D devm_clk_bulk_get_all_enabled(dev, &clks);
> +       if (ret < 0)
> +               return dev_err_probe(dev, ret, "failed to enable clocks\n=
");
> +       if (ret !=3D SUN55I_MAX_PROCESSORS)
> +               return dev_err_probe(dev, -EINVAL, "need %d clocks, found=
 %d\n",
> +                                    SUN55I_MAX_PROCESSORS, ret);
> +
> +       ret =3D reset_control_get_count(dev);
> +       if (ret < 0)
> +               return dev_err_probe(dev, ret, "failed to count resets\n"=
);
> +       if (ret !=3D SUN55I_MAX_PROCESSORS)
> +               return dev_err_probe(dev, -EINVAL, "need %d resets, found=
 %d\n",
> +                                    SUN55I_MAX_PROCESSORS, ret);
> +
> +       /*
> +        * The DSP, CPUS and RISC-V banks also carry traffic between the =
other
> +        * processors, which may already be running. Asserting the reset =
would
> +        * wipe their FIFOs, so deassert each one individually (avoiding
> +        * reset_control_array_deassert()'s rollback asserts on failure) =
and
> +        * never assert them, on unbind or on a probe failure, as in
> +        * sun6i-msgbox.
> +        */
> +       for (i =3D 0; i < SUN55I_MAX_PROCESSORS; i++) {
> +               rst =3D devm_reset_control_get_shared_by_index(dev, i);
> +               if (IS_ERR(rst))
> +                       return dev_err_probe(dev, PTR_ERR(rst),
> +                                            "failed to get reset %d\n", =
i);
> +
> +               ret =3D reset_control_deassert(rst);
> +               if (ret)
> +                       return dev_err_probe(dev, ret,
> +                                            "failed to deassert reset %d=
\n", i);
> +       }
> +
> +       /*
> +        * Disable all read IRQs and clear status, and disarm the host's =
write
> +        * IRQs in the remote banks, which an earlier kernel or bind may =
have
> +        * left on.
> +        */
> +       for (local_n =3D 0; local_n < SUN55I_NUM_ROUTES; local_n++) {
> +               const struct sun55i_route *route =3D
> +                       &sun55i_msgbox_routes[local_n];
> +               void __iomem *base =3D mbox->regs[SUN55I_PROC_ARM];
> +               void __iomem *wr_en =3D
> +                       mbox->regs[route->remote_id] +
> +                       SUN55I_MSGBOX_WRITE_IRQ_ENABLE(route->remote_n);
> +               u32 val =3D sun55i_msgbox_readl(wr_en);
> +               int p;
> +
> +               sun55i_msgbox_writel(0, base + SUN55I_MSGBOX_READ_IRQ_ENA=
BLE(local_n));
> +               sun55i_msgbox_writel(U32_MAX, base + SUN55I_MSGBOX_READ_I=
RQ_STATUS(local_n));
> +
> +               for (p =3D 0; p < SUN55I_CHANS_PER_PROC; p++)
> +                       val &=3D ~SUN55I_MSGBOX_WR_IRQ_EN_BIT(p);
> +               sun55i_msgbox_writel(val, wr_en);
> +       }
> +
> +       /* The ARM bank interrupt signals messages received by this proce=
ssor */
> +       irq =3D platform_get_irq_byname(pdev, "arm");
> +       if (irq < 0)
> +               return irq;
> +
> +       ret =3D devm_request_irq(dev, irq, sun55i_msgbox_irq, 0,
> +                              dev_name(dev), mbox);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to request irq\n")=
;
> +       mbox->irq =3D irq;
> +
> +       /*
> +        * The write IRQ of a channel is raised in the receiver's bank, o=
n that
> +        * bank's own line to this processor. Look the lines up now so a =
bad DT
> +        * fails the probe; each is requested only while a channel on its=
 route
> +        * is started.
> +        */
> +       for (local_n =3D 0; local_n < SUN55I_NUM_ROUTES; local_n++) {
> +               const struct sun55i_route *route =3D
> +                       &sun55i_msgbox_routes[local_n];
> +               struct sun55i_tx_irq *tx =3D &mbox->tx_irqs[local_n];
> +
> +               tx->mbox =3D mbox;
> +               tx->local_n =3D local_n;
> +               tx->irq =3D platform_get_irq_byname(pdev, route->name);
> +               if (tx->irq < 0)
> +                       return tx->irq;
> +
> +               tx->name =3D devm_kasprintf(dev, GFP_KERNEL, "%s-%s",
> +                                         dev_name(dev), route->name);
> +               if (!tx->name)
> +                       return -ENOMEM;
> +       }
> +
> +       mbox->controller.txdone_irq =3D true;
> +
> +       ret =3D devm_mbox_controller_register(dev, &mbox->controller);
> +       if (ret)
> +               return dev_err_probe(dev, ret,
> +                                    "failed to register controller\n");
> +
> +       return 0;
> +}
> +
> +static const struct of_device_id sun55i_msgbox_of_match[] =3D {
> +       { .compatible =3D "allwinner,sun55i-a523-msgbox" },
> +       { /* sentinel */ }
> +};
> +MODULE_DEVICE_TABLE(of, sun55i_msgbox_of_match);
> +
> +static struct platform_driver sun55i_msgbox_driver =3D {
> +       .driver =3D {
> +               .name =3D "sun55i-msgbox",
> +               .of_match_table =3D sun55i_msgbox_of_match,
> +       },
> +       .probe =3D sun55i_msgbox_probe,
> +};
> +module_platform_driver(sun55i_msgbox_driver);
> +
> +MODULE_AUTHOR("Tim Michals <tcmichals@gmail.com>");
> +MODULE_DESCRIPTION("Allwinner sun55i Message Box driver");
> +MODULE_LICENSE("GPL");
> diff --git a/drivers/mailbox/sun55i-msgbox.h b/drivers/mailbox/sun55i-msg=
box.h
> new file mode 100644
> index 000000000000..6645d8d9722a
> --- /dev/null
> +++ b/drivers/mailbox/sun55i-msgbox.h
> @@ -0,0 +1,95 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _SUN55I_MSGBOX_H_
> +#define _SUN55I_MSGBOX_H_
> +
> +#include <linux/bits.h>
> +#include <linux/interrupt.h>
> +#include <linux/mailbox_controller.h>
> +#include <linux/mutex.h>
> +#include <linux/spinlock.h>
> +#include <linux/types.h>
> +
> +/* Banks, in "reg" order */
> +#define SUN55I_PROC_ARM                        0
> +#define SUN55I_PROC_DSP                        1
> +#define SUN55I_PROC_CPUS               2
> +#define SUN55I_PROC_RV                 3
> +
> +#define SUN55I_MAX_PROCESSORS          4
> +#define SUN55I_CHANS_PER_PROC          4
> +#define SUN55I_NUM_ROUTES              (SUN55I_MAX_PROCESSORS - 1)
> +#define SUN55I_NUM_CHANS               (SUN55I_NUM_ROUTES * SUN55I_CHANS=
_PER_PROC)
> +#define SUN55I_FIFO_MAX                        8
> +
> +#define SUN55I_MSGBOX_OFFSET(n)                        (0x100 * (n))
> +#define SUN55I_MSGBOX_READ_IRQ_ENABLE(n)       (0x020 + SUN55I_MSGBOX_OF=
FSET(n))
> +#define SUN55I_MSGBOX_READ_IRQ_STATUS(n)       (0x024 + SUN55I_MSGBOX_OF=
FSET(n))
> +#define SUN55I_MSGBOX_WRITE_IRQ_ENABLE(n)      (0x030 + SUN55I_MSGBOX_OF=
FSET(n))
> +#define SUN55I_MSGBOX_WRITE_IRQ_STATUS(n)      (0x034 + SUN55I_MSGBOX_OF=
FSET(n))
> +#define SUN55I_MSGBOX_MSG_STATUS(n, p)         (0x060 + SUN55I_MSGBOX_OF=
FSET(n) + 0x4 * (p))
> +#define SUN55I_MSGBOX_MSG_FIFO(n, p)           (0x070 + SUN55I_MSGBOX_OF=
FSET(n) + 0x4 * (p))
> +#define SUN55I_MSGBOX_WRITE_IRQ_THRESHOLD(n, p)        (0x080 + SUN55I_M=
SGBOX_OFFSET(n) + 0x4 * (p))
> +
> +#define SUN55I_MSGBOX_RD_IRQ_EN_BIT(p)         BIT_U32((p) * 2)
> +#define SUN55I_MSGBOX_RD_IRQ_PEND_BIT(p)       BIT_U32((p) * 2)
> +#define SUN55I_MSGBOX_WR_IRQ_EN_BIT(p)         BIT_U32((p) * 2 + 1)
> +#define SUN55I_MSGBOX_WR_IRQ_PEND_BIT(p)       BIT_U32((p) * 2 + 1)
> +/* Write IRQ threshold field value 0: raised while at least one slot is =
free */
> +#define SUN55I_MSGBOX_WR_IRQ_THR_ONE_FREE      0
> +#define SUN55I_MSGBOX_MSG_NUM_MASK             GENMASK(3, 0)
> +
> +/* Where host port local_n sends to: the remote bank and the port in it =
*/
> +struct sun55i_route {
> +       u8 remote_id;
> +       u8 remote_n;
> +       const char *name;
> +};
> +
> +struct sun55i_msgbox;
> +
> +/* The interrupt line carrying the host's TX-done (write) IRQ for one ro=
ute */
> +struct sun55i_tx_irq {
> +       struct sun55i_msgbox *mbox;
> +       int local_n;
> +       int irq;
> +       const char *name;
> +       /* Started channels on this route; the IRQ is requested while > 0=
 */
> +       unsigned int users;
> +};
> +
> +struct sun55i_msgbox {
> +       struct mbox_controller controller;
> +       void __iomem *regs[SUN55I_MAX_PROCESSORS];
> +       /*
> +        * Protects the read-modify-writes of the IRQ enable registers, t=
he
> +        * receive drain with its pending clear, and the FIFO check and w=
rite
> +        * together with the held message.
> +        */
> +       spinlock_t lock;
> +       /* Host bank interrupt: messages received by this processor */
> +       int irq;
> +       /* Indexed by route (host port local_n) */
> +       struct sun55i_tx_irq tx_irqs[SUN55I_NUM_ROUTES];
> +       /* Channels whose startup() holds their route's TX-done line */
> +       unsigned long tx_irq_held;
> +       /* Serialises tx_irqs[].users and its request_irq()/free_irq() */
> +       struct mutex tx_irq_lock;
> +       /* Channels shutting down: send_data() refuses and never arms */
> +       unsigned long shutting_down;
> +       /* Under @lock: channels whose message waits for FIFO room */
> +       unsigned long tx_held;
> +       u32 tx_held_msg[SUN55I_NUM_CHANS];
> +};
> +
> +#if IS_ENABLED(CONFIG_KUNIT)
> +extern const struct mbox_chan_ops sun55i_msgbox_chan_ops;
> +
> +u32 sun55i_msgbox_readl(void __iomem *addr);
> +void sun55i_msgbox_writel(u32 val, void __iomem *addr);
> +void sun55i_msgbox_chan_to_route(int chan_idx, int *local_n, int *p,
> +                                int *remote_id, int *remote_n);
> +irqreturn_t sun55i_msgbox_irq(int irq, void *dev_id);
> +irqreturn_t sun55i_msgbox_tx_irq(int irq, void *dev_id);
> +#endif
> +
> +#endif /* _SUN55I_MSGBOX_H_ */
> --
> 2.53.0
>
Why a separate header?

Regards,
Jassi
