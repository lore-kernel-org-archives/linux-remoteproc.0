Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026858;
	b=k9v4aM0awpKx2aOk5BuPj248Iln4RtvmPYVlZw0p29hDa/mh6lUs8uq1mB/8P0hpCK/z
	 KRCvEOIJuQnpUfv+eyotpqvpqQCT2dREl4yy0WRh9CD+SlThNr/Ba7f82EiaEq3pmBGmy
	 LJeoNDTVuKTzJHyV66mEI0+ZRXrxAULGnabkrxcDcy8NL9wOne1tKS2qgxogdwllUaybu
	 bORiplq5ylzVLK7+klKue7sXOMQCDDX3SRdadsqZ37mJ3K7MII/9KRr1PD0otZjrlu2SJ
	 GsGw/N0HTxlC5smKhkZjNRRnAxpEy8yaJrQgzyhbUV37Gx1ls1y5bwa8T9tbwRH3Veg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XKMDMQq0PHSuvQHv0/CsPMPHxtI9HQw6lQXAd83QUFI=;
	b=qqb/jtdK7ysdEvLXcvBwXGXxwm2QfsslMH4B0VcvQRgqFVOnJgwqmwCEynG64V0opBXu
	 cZu7dyAaACqmNguWKXefwxu3kdbFgBKZ5mV9X0PYJss6Br0NiGFBI+3SnnkrUs/1298qw
	 mjRs94x6LvZpQaU/++56Ni4i2qFoSi0dduN4r2bp40NV/3mvBQl9mm1Bl/jfiRYwLKD8y
	 5Kbc8YUbqNFxOfxDemFAc2pc5eMsdTBXce6hIcWazxYNlWu+JJriBLeF88wi3S/XFyCfa
	 N6VS4pupj18Q/5OgX8K0X+tMosJqYvxRRwqb7+aYD4ymWJOMgQzAqkxVoWCfyQkhdqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SG23hzu1;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626B8606A31A
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 22:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SG23hzu1
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-862bb0a189aso588836a34.1
        for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 14:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797026857; x=1797631657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XKMDMQq0PHSuvQHv0/CsPMPHxtI9HQw6lQXAd83QUFI=;
        b=SG23hzu1TekpFeF8pTVdWQ5ccXRt5mMuOa89zC80syo2XiubnxZwUlefhEod/RpuIc
         KrqdGknF1/lxyJB4txfjJW0WVXkvaW1AUd6xvB+2a8MoBoEU5N/JwtUYQR7dDtt4mk9m
         75ezUA78DzN9drnji9sSe66YmxB5+qNhC1038feYjTDJoNSessb7LhXnmD/UgHctSzAs
         Hy1ecJXijlYUc9PT8im54jrlCfqggTRmauH8wsSlWY8WSDgzxGtoWmA3F59xsK60CTkV
         0owY0jYZH9t1YczgRTQbTf90v2jl5/VcNx2IA3qeJbCXFyFzGmGhe5mjChEWqmr45Zm1
         0fmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026857; x=1797631657;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XKMDMQq0PHSuvQHv0/CsPMPHxtI9HQw6lQXAd83QUFI=;
        b=Ei+mFkaFjh85f3shnUjHYnwAJCn4zsfkMXXU6LdqEGH58dVbp6NRYlqcR0Jgeu6tY7
         ka2q7awqv453pjKlcJ4T1UqhyQcU2pmcCTxAhpkKswQcW2I6Jifuk0fFJ5bCVRNdeib9
         B+J5G3CiRHJ/RwZQ68vH8OBReipdPXS5Keogofl51+D0g4oO92fFGg1jiLk1bBcaMcZW
         Trph645MjxZG1wHmhLW7p+SQhCPRYYCvqIVa18Di/JWhOa/IqXjhSzRbXfuYResu45Kb
         zYRr22t4Zd/zAvtBog0EAu+Vx76u8S9DF5DJpXCCFv9Gu+opNhyc7Lagzqw7TC30iJ6J
         Z99Q==
X-Gm-Message-State: APuU4Z+CLjtw9tg+RjC/LJ+tSslAxsSMKMH/FntzbcFlIF6cCqVobRsd
	81CghBWsKoehfLS0lU/gBGzVASdQnFeWr3K3mDqYSWz/3ZfEcrn2TFHZ
X-Gm-Gg: AZFdTZdNuAAfMBAjUpQohL2XXEcPDNo599pwIOmjIWuhysvlNU0XtwSwB3BQezyZzzp
	6pURAgE/6y+cTQdulKlqPe6PXevSjCasV/7wq4xAGzqO8NtQKOys1jhZfxbHPlLA4BPy5JZgNJp
	Y82PckwEjvhqH13tpXLtZieLogzQ6TVCMAt9xdxpbimM7Xc+I1XvaZsZaQmWut9tQrjiGMyEs6s
	mcDDCsXqGUlyI6k2KSuWJyhA8f8qijto3z7me13UurPCjNVNYQ1/WnxZ82bUX0QtN150xc1torp
	CxQ691OYTq09GzFMegUftok0XYUt+iSWyHaSbMF4tSpeNnd2WSbBoVfr9BtsQHc/T02r8eIELfG
	LO6ZcsJ0kzmHGGdMBHUmqmB1y/x55SYTRKCTZpRQmshNakPTpIdWkDyjesiaMijY02202FB6YZf
	O4SPbvvvmYA9v8xzzfXBg7CD7ve4vp0O4KZ4BDn1Zrg0PV9kd+pqr1luc/4gF1netKe9cUXcxQy
	n4RtIJvQI8fabC4vS38oEVScP1IeJ/BCXW8+FI4Qjh/AeODyFD90xh2KvW/hdAeZEwjLDJUyFQv
	P3fc8LHoy11J62nd2sD40Xn+Htjms6pvbHue5xhyjn1asbmDFqvHa4XoaWnB1BEzCILh6B+kF+K
	Lkx3iKbgaIKsy5YaGIjwsXvkLBNMbyBnA6lPy4u5sAufCxOabpbv3mat8kKH9avrCD70=
X-Received: by 2002:a05:6830:6764:b0:85a:e0c5:dc9c with SMTP id 46e09a7af769-8645bfa641bmr4201086a34.29.1797026857224;
        Fri, 11 Dec 2026 14:07:37 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bfc2893sm368817a34.19.2026.12.11.14.07.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:07:36 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] rpmsg: virtio: Reset device before deleting virtqueues on probe failure
Date: Fri, 11 Dec 2026 22:07:20 +0000
Message-ID: <20261211220733.705932-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When rpmsg_probe() fails after finding the virtqueues, it deletes them
without resetting the device, and the virtio core does not reset it
after a failed probe either. On virtio-pci modern the queues then stay
enabled, so every later probe of the device fails in setup_vq() with
-ENOENT. Reset the device before deleting the virtqueues, as
rpmsg_remove() does.

Fixes: bcabbccabffe ("rpmsg: add virtio-based remote processor messaging bus")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run the reproduction test.

Tested on rpmsg-next e4a3ce840f78 in a QEMU/KVM guest with a local,
test-only virtio-pci device with ID 7 (QEMU has none). A test-only
module parameter made rpmsg_probe() fail once, after virtio_find_vqs()
or after posting the RX buffers; then the device was bound again
through sysfs. Without this patch every bind failed (3/3 runs each):

  virtio_rpmsg_bus virtio0: probe with driver virtio_rpmsg_bus failed with error -2

With it the first bind succeeded each time. remoteproc's transport
does not check for enabled queues, so it is not affected.

 drivers/rpmsg/virtio_rpmsg_bus.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/rpmsg/virtio_rpmsg_bus.c b/drivers/rpmsg/virtio_rpmsg_bus.c
index ab960057ab30..2a967aa17825 100644
--- a/drivers/rpmsg/virtio_rpmsg_bus.c
+++ b/drivers/rpmsg/virtio_rpmsg_bus.c
@@ -1018,6 +1018,7 @@ static int rpmsg_probe(struct virtio_device *vdev)
 	dma_free_coherent(vdev->dev.parent, total_buf_space,
 			  bufs_va, vrp->bufs_dma);
 vqs_del:
+	virtio_reset_device(vdev);
 	vdev->config->del_vqs(vrp->vdev);
 free_vrp:
 	kfree(vrp);

base-commit: e4a3ce840f78363d281bf1ff4da1961b63b58bd1
-- 
2.56.1

