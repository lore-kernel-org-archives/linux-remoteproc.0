Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760852;
	b=qxPH5iqFfR3PYgvF4aq3Sx2Verqb3f/RnbKUmMQRIwUEY+rTleXS8zAMU8liqeR2MG9O
	 5JdvpUmZKFBx1ieuKL0cJm1f2f91FtyPjf/nefvuxqJHTqGYpx2pRfzaQUBOty3FHhPUZ
	 RuBG8hrzh5XOBmqk0Q9fUrmI3mle4ipV8vlr4VKbDkCYzElereS2iD22wVvZJ6q/xCshH
	 QyEtDDEyQqgyJuvK75kWnc6NPqsC0Jj6OnPAiMsa+KG7RFLF7FWdL5Tjc0NxbFGfG0NOF
	 EFk7NFcpj4faJXTeDjdOmcEya3LAsMHzWItIy2Y425l6xgG7XfuRI0//Dj0tWUzTlgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760852;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=d0SXx5KVgcCbGV0MR1fWuDNxdkGIQ3iCob1M8i7C4mI=;
	b=XCFZHJCl0jC2Phqgm0bftApHmyZBnN2J43jTPpdTev/mVozs795DL+l3Qd91WMq400gy
	 2rNS4sJX+eT1avRH6KU7ny0HrjhfFpLMWfjYnwjqHhh5piBP4XbFzlJ2o1hTMeifMPmw1
	 mf635QfMMsmHuMxS4LGMpN4FHKKgbY1diDtJfub/4C87KMmZGfNPN9t2ppXL2cZohySEL
	 ynMdf7RntmBOqsXPy52n6EmF/RsGJeHKJVXZ15/mITZIW0dwGjMrvM1k2DQkToFWWvXUG
	 Ya2LT5VsMNuuiw+DvijU4aE7JIE4A5VsDq7ETmReAnmmGwAM7fXcMsgC1IN/MNK1qTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=TaFERiys;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA606606A684;
	Sun, 20 Dec 2026 10:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA606606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=TaFERiys
X-UUID: 39771174fc5c11f1a7aecdb2598be72c-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=d0SXx5KVgcCbGV0MR1fWuDNxdkGIQ3iCob1M8i7C4mI=;
	b=TaFERiysVqHf9UfyK29tAd7ynm3Q2aFfer9RM2v7lVIoEIcep2JrCEJGO7HBaTwuYVz/kWpLJx+eZYZfeVBqYNN4I+9op0fA6hM9p6RISZpC8NF5F4fYd0u8RJGoFxl836rAyx57izoNe/brixkVvVr5WZIZqJT1yw97c7YFCAk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:3aacbd3f-ab7c-4218-8bfd-56cc69e28e48,IP:0,U
	RL:0,TC:0,Content:-25,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:-50
X-CID-META: VersionHash:d36851b,CLOUDID:63de9e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 39771174fc5c11f1a7aecdb2598be72c-20261220
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 577966660; Sun, 20 Dec 2026 18:00:45 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:44 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:42 +0800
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
Subject: [PATCH 07/34] media: mediatek: vcodec: bound VP9 frame geometry
Date: Sun, 20 Dec 2026 18:00:01 +0800
Message-ID: <20261220100028.2627682-8-kyrie.wu@mediatek.com>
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

The VP9 decoder copies frame dimensions from request controls without
checking them against the configured CAPTURE geometry. An oversized frame
can reach buffer setup with a smaller CAPTURE layout, and a maximum
minus-one dimension can wrap when copied into the 16-bit firmware field.

Reject oversized dimensions immediately after obtaining the frame control,
before frame-state construction and working-buffer allocation. Compare
the minus-one fields directly to avoid converting an unchecked dimension
into the firmware representation.

Revalidate nonzero frame dimensions against the current CAPTURE geometry
at CORE buffer setup, before calculating the aligned area, assigning DMA
addresses or updating the cached DPB. Preserve valid frame parameters and
existing buffer addresses and offsets.

Fixes: 5d418351ca8f ("media: mediatek: vcodec: support stateless VP9 decoding")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../mediatek/vcodec/decoder/vdec/vdec_vp9_req_lat_if.c     | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp9_req_lat_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp9_req_lat_if.c
index 0c7a4fba0a5e..04987dcdcd69 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp9_req_lat_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp9_req_lat_if.c
@@ -960,6 +960,9 @@ static int vdec_vp9_slice_setup_pfc(struct vdec_vp9_slice_instance *instance,
 		return -EINVAL;
 
 	hdr = hdr_ctrl->p_cur.p;
+	if (hdr->frame_width_minus_1 >= instance->ctx->picinfo.buf_w ||
+	    hdr->frame_height_minus_1 >= instance->ctx->picinfo.buf_h)
+		return -EINVAL;
 	vsi = &pfc->vsi;
 	uh = &vsi->frame.uh;
 
@@ -1683,6 +1686,10 @@ static int vdec_vp9_slice_setup_core_buffer(struct vdec_vp9_slice_instance *inst
 	plane = instance->ctx->q_data[MTK_Q_DATA_DST].fmt->num_planes;
 	w = vsi->frame.uh.frame_width;
 	h = vsi->frame.uh.frame_height;
+	if (!w || !h || w > instance->ctx->picinfo.buf_w ||
+	    h > instance->ctx->picinfo.buf_h)
+		return -EINVAL;
+
 	size = ALIGN(w, 64) * ALIGN(h, 64);
 
 	/* frame buffer */
