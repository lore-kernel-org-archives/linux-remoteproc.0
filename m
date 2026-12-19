Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797694784;
	b=OW1k4HtPp5mzMMHVHU3RSb7GhKqtgXRV6+aTo3nLQBbBFHkiOx5zU50VZjuC/F4177bH
	 CHaLYCNvVsW9/zCANIHvd/3nvrwTCAp2ibnFN8xfGezSBuz9PKHtUwGLyidvYiBCaUN6k
	 OXf1bAzsniXPZAFY3p/QuddhHrQrGepKJtOEAWmXiylOgCx9CVlMtZG3QE+oT0+YshCbw
	 92qDnSoh8Je1GWNmlRzLZ0zfPQXvrtZZtjluE65uaRobQmyQ4RHACH3QVyh3IvuyOPo6D
	 /QJ0mukIwsh9AbzYacyL4nQdZK39zsRxV7YY+0bi7G2w/XVgZYEBso6HjmaCRmbUPEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694784;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WeI+xwAdzXyRcy4Yby4hBX9lHUE/OMPpbbcwuQIEetc=;
	b=L/Dy6E7W1fYhzI6n/f5S200ba2N5C7/WRYwatj81XjldCFKPkbXe9r5twZxFeja3j8bE
	 lwzwj8DM+COf3PZvPOEdd41LSs3jEBD/P4Ym0A+PvtcVRoFS/7CnFh1Z8RyAnnzJyJAOD
	 P/2DNxQ89tIn5iRddTuho7mESMeHlPZg+LwsS8CS5cXLwrwkfovPl4QDO0Cmw1J/nfPrf
	 h1EfMxL+dcM+wGObC2ggTdSomidVl2hybqJc3QbfuU3HE37+EfQpoLSXAtruOKiqNT2AS
	 +1i1AEg+z7yNpa53A9tbrfyweLxWfNQsoGZ/6xNuD61IFR8IV9Chd1+Ap60qNCaIcUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqyZ8M9U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F31606A32F;
	Sat, 19 Dec 2026 15:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqyZ8M9U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797694784;
	b=tQD46qkt7RNBX6VCQbPtSMig95ZaCytCusBYV9abQ6DkbJRPCxQrdgnra8LaV5IGtcoq
	 ZJZTKRYLm9HpsEIIx6ckTkbA9ysXRpTpiBUg7AATkwY2Cs2nogb8jE7Kqi23aUSxCL34Y
	 95iHpYODTY4EL7V2DNiqIVldBrK3y87aNLDNTj1hdGyh5q7eWGNDWlRmjrfAF5tMP3YXI
	 u1r4rYHCEsbG2P75dcKt9hIOvwOrUSFcIClE1KZ5erlRKugen2JotiAZnz4HvCD/6n/BU
	 d0vfd3b/n9X4L3ZzCaIZM9lyRICRTmvc1Hd0VjICliaoSBk+4loqrqo4X1BJHabwsPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797694784;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WeI+xwAdzXyRcy4Yby4hBX9lHUE/OMPpbbcwuQIEetc=;
	b=XPvha4pIUfNs3AtjkCFwqeKlXMir1ISc7mNrWKKZQ20h7CKyYqfWgn0xqyv/e4bgkzW+
	 GrhBrV8c0fnZ6CRBT3EgVk6/WqF57pUODnP+nPO9txvdZ/UOOdrSlnRvRvr4ISK+8jvgg
	 YsppE6oBd0hviR9eyZEMmkjO9Kqjvcm3ejelDCDBW+gGVQyctYN816/t0UNUFBt1aZLjj
	 evrw4HCrVshipjVcApmA5F2Mz8Dt5XkVzKn+kCYkO+whrCtu4y+11C+859i19NU6TiPQE
	 t1nfo1jzjszzOJ0UBl2hwiJvTQPir5emU7/N+Pzoh7a6qyYK+oD8Z7/1bo8lMMK4M3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6ADE61F000D9;
	Sat, 19 Dec 2026 15:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797694784;
	bh=WeI+xwAdzXyRcy4Yby4hBX9lHUE/OMPpbbcwuQIEetc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kqyZ8M9Uqn2WEkr1V1bI8J+dkpeJqwvgiZM2/wCeL+Dw9yIxusPeIDc3io+YErrzG
	 fgckSCwurtD5kwemKVYRt/GWYb/kxdiV+9pVLXSfjT7BXOgWXPaTMEi+DBQ3AOOI1b
	 lMQg8yjahsxbvY1/93HhGgHZzfy+fiOkhEdCyK/xPTpdO/8voNAcvQQndllxitony3
	 xAQRY/Lz9X7Q1zEHnEVFld+rF4OaNL4UCGegJzFUhWhAfFR51pPd4cIb0TJFJ9nGG6
	 1F6Z+eTKUVc/PWdjy5DtmMm9j0NWn5qszVmDKf9fXvVnTMbQeavAxiAJW50aG0VbMm
	 OPVTpUcPxH9DQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BD2C155916;
	Sat, 19 Dec 2026 15:39:42 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Sat, 19 Dec 2026 16:39:42 +0100
Subject: [PATCH] rpmsg: qcom_smd: support wakeup interrupt for SMD edges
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
Message-Id: <20261219-qcom-smd-wakeup-v1-1-46de1a370dca@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBBFr0Jm7RhbFaJXMS7a6SDVUHBG0IRwd
 1tdvpf/3wLKElnhXC0gPEeNQ8pgNhVQ59KNMYbMYHe2Ntac8ElDj9oHfLsHTyO25lhbE4hpbyG
 /RuE2fn7Fy/XPOvk706tkysI7ZfTiEnVFzc32gEINFg/r+gURhdk3kwAAAA==
X-Change-ID: 20261219-qcom-smd-wakeup-f15621dcec32
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797694781; l=3868;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=jHPfuh2I8f5Q/Z0ugiljjWkvIO7L6I8o0oEErNtqqQ8=;
 b=XqTxUda/EhXpbma7+RMJfDnJ4c1Dgr07kww9rsLp9WACZ/hMIiXe8q14GEmpFNndxVwgxU7Lh
 JxvdmXC3eXBD9rEmOmCtvC8izl2v+MVcB3GgpTK6vFEgEK49vmpoM8x
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Qualcomm SMD edges carry IPC traffic from remote processors such as the
modem (MPSS), ADSP, WCNSS, and RPM. Currently qcom_smd_parse_edge()
requests the edge interrupt without registering a wake IRQ or marking
the edge device wakeup-capable.

During s2idle suspend, suspend_device_irqs() masks the SMD edge IRQ,
preventing the modem from waking the application processor when an
incoming voice call or SMS arrives over QRTR/SMD. The pending call
indication is only delivered once the system is woken manually by
another source such as the power button.

Following the same pattern as drivers/soc/qcom/smp2p.c, mark each SMD
edge device wakeup-capable (disabled by default) and attach its edge
IRQ via dev_pm_set_wake_irq(), clearing it on error and edge removal.
Using dev_pm_set_wake_irq() instead of IRQF_NO_SUSPEND lets the PM core
arm the IRQ as a wakeup interrupt only while wakeup is enabled in sysfs,
and lets it resume and replay the edge interrupt handler normally after
s2idle, rather than running handlers with interrupts masked during
suspend. Keeping wakeup disabled by default avoids regressions or
spurious wakeups on noisy DSP/RPM edges while allowing userspace to
enable wakeup selectively on the modem edge, e.g. for incoming calls
and SMS.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
Mark SMD edge devices wakeup-capable and register their edge IRQ
with dev_pm_set_wake_irq(), following drivers/soc/qcom/smp2p.c.
Wakeup stays disabled by default; userspace can enable it per edge
in sysfs, e.g. on the modem edge so incoming calls/SMS over
QRTR/SMD wake the AP from s2idle instead of being masked by
suspend_device_irqs() until a manual wakeup.

Tested on Motorola Moto G5S (msm8937): compile-checked with
LLVM=1 ARCH=arm64 W=1 (clean, checkpatch --strict clean).
On-device, with wakeup enabled only on the modem edge via udev
(pronto/lpass remain disabled), the phone entered s2idle and an
incoming cellular call woke it unattended - suspend exit and
ModemManager 'ringing-in' at the same second, no power-button
press, no dmesg regressions.
---
 drivers/rpmsg/qcom_smd.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
index 7dbe1c6ef..f9b755f91 100644
--- a/drivers/rpmsg/qcom_smd.c
+++ b/drivers/rpmsg/qcom_smd.c
@@ -12,6 +12,7 @@
 #include <linux/of_irq.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
+#include <linux/pm_wakeirq.h>
 #include <linux/regmap.h>
 #include <linux/sched.h>
 #include <linux/sizes.h>
@@ -1428,6 +1429,20 @@ static int qcom_smd_parse_edge(struct device *dev,
 
 	edge->irq = irq;
 
+	/*
+	 * Treat the SMD edge interrupt as a wakeup source, but keep it
+	 * disabled by default so userspace can selectively enable wakeup
+	 * per edge (e.g. modem edge for incoming calls and SMS without
+	 * waking on noisy DSP or RPM edges).
+	 */
+	device_set_wakeup_capable(dev, true);
+	ret = dev_pm_set_wake_irq(dev, irq);
+	if (ret) {
+		dev_err(dev, "failed to set smd wake irq\n");
+		device_set_wakeup_capable(dev, false);
+		goto put_node;
+	}
+
 	return 0;
 
 put_node:
@@ -1519,6 +1534,7 @@ struct qcom_smd_edge *qcom_smd_register_edge(struct device *parent,
 	return edge;
 
 unregister_dev:
+	dev_pm_clear_wake_irq(&edge->dev);
 	if (!IS_ERR_OR_NULL(edge->mbox_chan))
 		mbox_free_channel(edge->mbox_chan);
 
@@ -1542,6 +1558,7 @@ void qcom_smd_unregister_edge(struct qcom_smd_edge *edge)
 {
 	int ret;
 
+	dev_pm_clear_wake_irq(&edge->dev);
 	disable_irq(edge->irq);
 	cancel_work_sync(&edge->scan_work);
 	cancel_work_sync(&edge->state_work);

---
base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
change-id: 20261219-qcom-smd-wakeup-f15621dcec32

Best regards,
--  
Devon Openheim <devopenm@proton.me>


