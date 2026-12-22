Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911053;
	b=g4geZ2UwfefWTBE0zFfFdE+e9W0/swMfsZga5wkC6i/tqFUbNp9R5n9CsrtweSCq4c4H
	 v193v5EJjqstrEm3PS0jwTcOSWf8/7L1UWxaQuAeRB+NEK1tkZWTVpwi2tftA2F81tgyy
	 mNnWC1SzP+cURL15K2a+pM9K8ZwX2JThnHWRjSiBTGakyBbDnRAVm7mkefqfTupXzovq5
	 VwTeNrsOYg5vp2wJOyf/Rr6CQGdj+4Ml0l7zkzs0+dtmI3+/CTIMdT61XyP4Llunaw0tu
	 mz+3H+q8/bMlAwpG6oIrTyZRZ7YbbDgx/m/orKkvJOYR1wkvasLC4Pfcx/SzIlcD5gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rWo2AOxbCIL56ds+eUEAEji81K9gVuVkrrbfE8OnaHY=;
	b=kgA/GRqRXxA2bsHx2XxIC0NtRYWe+wMj3VxKNgSROQfDjYJe/6PYwzHsavz+KWoz5+p8
	 w3rjEN1d9AuXYA62kn9ScP8VwEuffrEryjj8sfNlePTq9SG1CFOSUfQOBFDi70XOUrcjD
	 BPyo+KbZMl7gpbo2RWCV98x+99UDfbjODS8X2UYmxnnQO183F7em5GOtNbPhtAL5+tG4v
	 ec/xdiusKwZkrUKnwXAGJVycvBWvf/IL0a72ZK/zVkwdP4jVbTjCXaZLopfXJt8Kdt9tT
	 qkDmsFdfuktrclTLcfHejsRRrJV7K4NNXqFqO1I1T1zNUCNa+yxUjQtER9FzP1EM2SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzXMUZir;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4ECA606A333
	for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 03:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4ECA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzXMUZir
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-702fd86d674so395646eaf.2
        for <linux-remoteproc@vger.kernel.org>; Mon, 21 Dec 2026 19:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797911052; x=1798515852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rWo2AOxbCIL56ds+eUEAEji81K9gVuVkrrbfE8OnaHY=;
        b=AzXMUZir1RnjwaegW8DNCTLvCGg//vTuSZEAUpYuUCmjXF+ODJmQit+O9OFOYl8YQk
         fhlKVsJaxKj52wUmAGyY9t9BB1LlPTLGHP0ZKCVvlBt5KjyFZkH3sp4Y4WFwehV3z0uW
         1T7TPk4FuRwg2hIimPBx1sX6YXFQJMzSM++PsWaUK9zOSfVHU3nzpQ6VxTI1Gfe0e9Um
         MTldQTtZ6L9EHX5ecOufcSeNSlcBxVpINKC6GESErUKtpbJdCDYdudrjzJobogNqSQEH
         ydJR4HdWu0ZvEyqzKGDf25GdouTw2n5Xg47+W1A5USrW7syS4vRuTEIEa/VErtOm2Kts
         BQJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797911052; x=1798515852;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rWo2AOxbCIL56ds+eUEAEji81K9gVuVkrrbfE8OnaHY=;
        b=1OlIfCttLGCFxb6JgC+GTfBX0G2ZgULhMJvyivlO/jiTw8wFJGbT2xVz6YTh3Ph/OP
         HfVhteQPZ0NFYIZnYLtOAwX59Z9VLXhiN3TVH0UJrw6xEWdpstGi407WMZEidvs9JG2i
         mDF+8ytj8qQRab8TOBNPs9gHx4Wuk2nGgtquKWT8ypv1If3u7XWJSIHv5Ytu1LbJPlob
         8chPshWOoSx+wodf2l1YVPsIPExpzLVsusyTHUVcmU5/psS0iqnXNKKPjkpVjDjO4TEr
         DQW61odiKxexo+VemxZZwji19gR3rGA5O3g0pk/sRLMMQ90xNfnYUC7QjrMa3iX937/u
         gTtQ==
X-Gm-Message-State: AB4q+uF3auLhXjfDzKm3FdKbBF4EwtC/gVwew3nENIuyQS5qqGG8lusc
	h7QEtBo1hTP9MXvUIIar9GfuUUtSSLxAnB/wohrpKaWN9gezysx4izm6GKobqg==
X-Gm-Gg: AZFdTZdTwySmkrArqc+dBSX8mnsaNTRBrobMmxEv5e5y551KxzPsK4zzJ+oGpGehnw6
	OwrGqy2ZMptSMwDQTdQVUYJEqHxYwogbE6BibeSkmYAInlKCI655sNbazbiG44yjqZlhKdxbXq5
	YMxDgMF8/ICnE36zOjY2oa01eK/NPygiwAboUESnehSx3g4G2jmYvCIkzeB6A2WkQO5gUc9oLfX
	3QA2hAykTQ+XzzGoU6fOIFcF90F3+v1Keikl42FoXW9efOwVNQ+chGUPkfrEHcwnf+DYr5u0PK4
	QcNfTtQDfTh0DHrIqN1ocZDO2JWTMiWLnk8AQrjkzcQv0KOkzce5OMNOqK0MFbCO3f8cT/9FAlK
	7xFcjjNhcaNKtdJkleX+kolAdZd/dHLV91/LvTiXw1tFURQUzYKV9fveTykCSxmr/+Tbq+vpJkM
	pA77wn4fJ2CierEXO/fm9aaVHCz1LDFePw6bjjKOhINsm2KkPXO3p9RM8D7X+TJYGotM+tWsHcB
	i9/+dAhSZV7PNUzu0lUrjMqb4NcYeqKC9PC2wAchsZP+PcCNL6jhnUqel6Sn/f3y5rjjggrKMdY
	FLTlxmJNKJhWiKpXHEjjGmZctAVMk5emvA/fsMEfbneVGEbMnEsQA5z9MRPDQUAc2a2/esd7NY0
	fQw+h0i947aoYR9LRNeSNh0RZEUX41UmSq0k3HPwOz6igtYvL1m6tSaceTgp6ZUdbpX4QXXQ97S
	oLaAMXHG1BR+H9
X-Received: by 2002:a4a:ee0a:0:b0:71c:8173:62a2 with SMTP id 006d021491bc7-73abcd629camr586332eaf.1.1797911051710;
        Mon, 21 Dec 2026 19:44:11 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-513118217e4sm8215210fac.5.2026.12.21.19.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:44:11 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] rpmsg: virtio: Set vdev->priv before finding the virtqueues
Date: Tue, 22 Dec 2026 03:44:01 +0000
Message-ID: <20261222034407.1212056-2-oss.patchbox@gmail.com>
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

rpmsg_recv_done() and rpmsg_xmit_done() take vrp from vdev->priv, but
rpmsg_probe() sets it only after virtio_find_vqs() and after posting
the RX buffers. A device that raises a used-buffer interrupt in that
window makes the callbacks dereference a NULL vrp.

Set vdev->priv before virtio_find_vqs(), after the wait queue and
locks the callbacks use are initialized.

Fixes: bcabbccabffe ("rpmsg: add virtio-based remote processor messaging bus")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run and the reproduction test.

Tested on mainline f0457033b41d (x86_64, KASAN), which has the same
probe code, with a minimal virtio-rpmsg device and a test-only QEMU
hook that completes a never-posted TX buffer and raises the interrupt
as the TX queue is enabled. Without the patch, 3/3 runs:
    BUG: KASAN: null-ptr-deref in _raw_spin_lock_irqsave+0x82/0xf0
    Write of size 4 at addr 0000000000000090 by task swapper/0/1
     __wake_up+0x1c/0x60
     vring_interrupt+0x204/0x560
     vp_vring_interrupt+0x83/0xf0
     ...
     vp_modern_find_vqs+0x7f/0xd0
     rpmsg_probe+0x2c0/0x1360
With the patch, 3/3 runs probe with no reports. make W=1
drivers/rpmsg/virtio_rpmsg_bus.o: no new warnings.

With priv set first, an early TX callback only wakes sendq and an
early RX callback gets no buffer from virtqueue_get_buf(). This is
independent of my earlier "rpmsg: virtio: Reset device before deleting
virtqueues on probe failure"; the two apply in either order.

 drivers/rpmsg/virtio_rpmsg_bus.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/rpmsg/virtio_rpmsg_bus.c b/drivers/rpmsg/virtio_rpmsg_bus.c
index ab960057ab30..003a657b3012 100644
--- a/drivers/rpmsg/virtio_rpmsg_bus.c
+++ b/drivers/rpmsg/virtio_rpmsg_bus.c
@@ -903,6 +903,8 @@ static int rpmsg_probe(struct virtio_device *vdev)
 	mutex_init(&vrp->tx_lock);
 	init_waitqueue_head(&vrp->sendq);
 
+	vdev->priv = vrp;
+
 	/* We expect two virtqueues, rx and tx (and in this order) */
 	err = virtio_find_vqs(vdev, 2, vqs, vqs_info, NULL);
 	if (err)
@@ -958,8 +960,6 @@ static int rpmsg_probe(struct virtio_device *vdev)
 		WARN_ON(err); /* sanity check; this can't really happen */
 	}
 
-	vdev->priv = vrp;
-
 	rpdev_ctrl = rpmsg_virtio_add_ctrl_dev(vdev);
 	if (IS_ERR(rpdev_ctrl)) {
 		err = PTR_ERR(rpdev_ctrl);

base-commit: e4a3ce840f78363d281bf1ff4da1961b63b58bd1
-- 
2.56.1

