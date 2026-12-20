Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760849;
	b=0tPzpJHl1ufNxhE3G0JCjPbGWVKyISqXcWo6whgDEIzNZrhw4f2KKx/E696bmHW/lmH7
	 NCfvUoqmkxkmyAdXvb2gIWZRgEqkISX7T0g9rHufw/DPzo0BhQzoFkE3gBe4L3KC6b8ky
	 7C5pFTe54lm6nDgsbid8vLWxokDjb5iCm8gvfmIxgK4KUYHwQ4NU3THP1tQ/DJpEzGCmS
	 Hum5ACmMxvsaqhCVccNhfN2t6go0wmhLX7efW2e7GhF7lFxalbybBzWiIb16iOz8yITOS
	 O7eTsVIR2eqQA7jFZDqX100gElG4qOTqU+IMzNujAlX02EdLO/nUz5T88hwQeNu2+6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760849;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=1FTU+fJjTSGuGv+/f+mYgPKT8u6SLquC7V0UOc6wxzY=;
	b=eSVXHc1+yVMADNvq2mTsqCwR5FuH7EJZySl2R4EswGMaNHUnR196oflB4VlCJMJGW+8N
	 zJ7mNmbzgzoaujS3owFnSopOpk7n1jqCvILLvIEjEFy2o7CppabYWiErnZ8fd7GPdvzEE
	 KmOZu8/Ot5CyGOmgN8ABa7AJIg6IIfAZ0q12kOMpLk9vRb3F22kvcgAMZnS2tq7yXMHmU
	 tBa1DVo/FW06acKbl1kxsQNiW+qT5yQQU3MIfq7ee4+GPFuQD0nBTBiS6IYZs8nUoMFYL
	 gcjgAIqm9lY2+AZGr5TKMfETaqT3J2BMt+Qrs0DzvjzvdhkLp8ML+c/x/lGDvUfqW2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qmz6QO3j;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF34606A68D;
	Sun, 20 Dec 2026 10:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DF34606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qmz6QO3j
X-UUID: 3861fea2fc5c11f1b9cf3d4034dccee2-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=1FTU+fJjTSGuGv+/f+mYgPKT8u6SLquC7V0UOc6wxzY=;
	b=qmz6QO3jmIfHAizrDLWT63IsT2Csr8su386NuGqRv7Zy19fwwUSvUIxXjkq92mAqWlzqOZBgcpCAkI/PraBHmP8EzXalSG7VfYDIIgsHMtx439YRbUaQmOSkdY7ykSAq+1M/oVwWCirrsL1mMMPc5ayfxXAjWvAZKtf8v2KHwv0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:62e57795-9427-48d8-a0d1-1c652b681fea,IP:0,U
	RL:0,TC:0,Content:-5,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:-30
X-CID-META: VersionHash:d36851b,CLOUDID:4a162b22-bdbe-4947-90a2-b6d10ffcbddc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3861fea2fc5c11f1b9cf3d4034dccee2-20261220
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 702879361; Sun, 20 Dec 2026 18:00:43 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:42 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:41 +0800
From: Kyrie Wu <kyrie.wu@mediatek.com>
To: Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Sakari Ailus
	<sakari.ailus@linux.intel.com>, Laurent Pinchart
	<laurent.pinchart@ideasonboard.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Tiffany Lin <tiffany.lin@mediatek.com>, Andrew-CT Chen
	<andrew-ct.chen@mediatek.com>, Yunfei Dong <yunfei.dong@mediatek.com>,
	Minghsiu Tsai <minghsiu.tsai@mediatek.com>, Houlong Wei
	<houlong.wei@mediatek.com>, Nathan Chancellor <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, Nicolas Dufresne
	<nicolas.dufresne@collabora.com>, Kyrie Wu <kyrie.wu@mediatek.com>, "Hans
 Verkuil" <hverkuil+cisco@kernel.org>, Sebastian Fricke
	<sebastian.fricke@collabora.com>, Guangshuo Li <lgs201920130244@gmail.com>,
	Michael Bommarito <michael.bommarito@gmail.com>, Haoxiang Li
	<lihaoxiang@isrc.iscas.ac.cn>, Qianfeng Rong <rongqianfeng@vivo.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>, Alexandre Courbot
	<acourbot@chromium.org>, Xiaoyong Lu <xiaoyong.lu@mediatek.com>, George Sun
	<george.sun@mediatek.com>, <linux-remoteproc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-media@vger.kernel.org>,
	<llvm@lists.linux.dev>
Subject: [PATCH 06/34] media: mediatek: vcodec: bound AV1 frame geometry
Date: Sun, 20 Dec 2026 18:00:00 +0800
Message-ID: <20261220100028.2627682-7-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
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
Content-Type: text/plain
X-MTK: N

AV1 frame controls carry coded dimensions and a super-resolution width
independently of the CAPTURE layout. The decoder copies these dimensions
into its firmware parameters without checking them against the negotiated
CAPTURE geometry. An oversized frame can therefore reach the firmware
with CAPTURE buffers sized for a smaller image.

Reject frame widths and heights exceeding picinfo.buf_w and picinfo.buf_h,
and reject zero or oversized upscaled widths. Compare the minus-one frame
fields directly against the buffer dimensions to avoid overflow when
converting them to pixel counts.

Validate immediately after obtaining the frame control, before updating
frame state, allocating working buffers or publishing DMA descriptors.
Keep valid frame parameters and CAPTURE addresses and offsets unchanged.

Fixes: 2f5d0aef37c6 ("media: mediatek: vcodec: support stateless AV1 decoder")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c       | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c
index 289fa3cf0531..c87ee3224429 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c
@@ -1619,6 +1619,11 @@ static int vdec_av1_slice_setup_pfc(struct vdec_av1_slice_instance *instance,
 					V4L2_CID_STATELESS_AV1_FRAME);
 	if (IS_ERR(ctrl_fh))
 		return PTR_ERR(ctrl_fh);
+	if (ctrl_fh->frame_width_minus_1 >= instance->ctx->picinfo.buf_w ||
+	    ctrl_fh->frame_height_minus_1 >= instance->ctx->picinfo.buf_h ||
+	    !ctrl_fh->upscaled_width ||
+	    ctrl_fh->upscaled_width > instance->ctx->picinfo.buf_w)
+		return -EINVAL;
 
 	ctrl_seq = (struct v4l2_ctrl_av1_sequence *)
 		   vdec_av1_get_ctrl_ptr(instance->ctx,
