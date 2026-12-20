Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760843;
	b=N0utuEwmTxByoEbOh1vBDegfTyA8HM2k9HliyKE0QX73IvC2yncUvJurQp17irGShc05
	 M+2NEZ/1VFDJCaPyP1DjcHSwrcl9V7cA1RsHqZGu2uccmBJvc/0mjHjuOamqOw94leTe+
	 t2hyizAoM7WARN7EPbSzZuBdpHfwG0H+WHOBO+FpErQEABjOfMFePRHOxnAlHW4PGZd22
	 1AKKDfx6l298YrEYYj0fhMx6Y/qXxI/us3lbEHdogCP1mGNjAxgXxoEkFbmmNzyU5nTGr
	 4IHekAXLsHx5PkHMnHOHOeap0i7d2ALxRLZpll+i80RSuPadcbLD8V22fOpJgdTVTIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760843;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=eDT8OfzLq1i7VLtZyTCSNFNRK99E7FtC6jfNdn29FiI=;
	b=A9UQegXoDOxBgsYi7HCW0qUgeCvPJ0tne0zicllQg6Hw34Jd9rgH05aNZEAkPPcoMsul
	 OUhAdPVffD8Mdf7jIEJsZs4+xR/Im6SaDAXWVwsJ0Nr0cmsEKvevuJI/SoPHoN+9nfbp+
	 cRIW8VyA9mAVgiUEp0R1WL9/NpYE9XZ0efxCUc6I20G0fcoVCHCXQcKkM5KpzNrAYVhWK
	 aSvhnqMN3F7Wsgnv1vDEHf3pHnl4lqdeUES6/pvaci1nTHdzD8TICBy2d2CSqrbiMb2Fr
	 orFlz3mMpL3HD1oWsQ4wAoNOjvwGW6Zu385b2r9G3Vz5NEXLd6G5lsXv7ukeUp8M37Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=o4ChIyn6;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB4C606A681;
	Sun, 20 Dec 2026 10:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB4C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=o4ChIyn6
X-UUID: 345c6a18fc5c11f1a7aecdb2598be72c-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=eDT8OfzLq1i7VLtZyTCSNFNRK99E7FtC6jfNdn29FiI=;
	b=o4ChIyn61pO+lrLBKHFoaBEjEmVpc/j5sElydNlVuk4/0t6OwLxmkMvwcNmPG82A2gfLPoZB2acDdjarM5QbFXWHEg6YLwLKpjSPuCxzyCaSJaZ164yn/HR3nhAnRQf11CI+ej9lGfEc4+7qJkEc5IxrB/2hHF1J+NApODTR48Y=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:72344ec0-72df-4ed3-b454-a79054acf01d,IP:0,U
	RL:0,TC:0,Content:0,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:0f162b22-bdbe-4947-90a2-b6d10ffcbddc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:2|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil
	,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 345c6a18fc5c11f1a7aecdb2598be72c-20261220
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 435096651; Sun, 20 Dec 2026 18:00:37 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:35 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:34 +0800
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
Subject: [PATCH 02/34] media: mediatek: vcodec: reject format changes while queues are active
Date: Sun, 20 Dec 2026 17:59:56 +0800
Message-ID: <20261220100028.2627682-3-kyrie.wu@mediatek.com>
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

The decoder S_FMT busy checks set an error but continue updating the
queue format, geometry and codec state. Subsequent initialization or
picture-info calls can also overwrite that error. Stateless OUTPUT
format changes bypass the OUTPUT busy check even though they update
CAPTURE geometry and may select another codec without reinitializing it.

Return -EBUSY before changing state when a CAPTURE queue has allocated
buffers or a stateful OUTPUT queue is busy. For stateless decoders,
require both queues to be stopped and CAPTURE buffers to be freed.
Allow an allocated OUTPUT queue to retain its buffers for a resolution
change only when its codec is unchanged.

This preserves the stateless resolution-change sequence, which stops
both queues and frees CAPTURE buffers while retaining OUTPUT allocations.

Fixes: 590577a4e525 ("[media] vcodec: mediatek: Add Mediatek V4L2 Video Decoder Driver")
Fixes: 8cdc3794b2e3 ("media: mtk-vcodec: vdec: support stateless API")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../mediatek/vcodec/decoder/mtk_vcodec_dec.c  | 27 ++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
index 68a8dab1b050..d55e3c09e00f 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
@@ -481,26 +481,35 @@ static int vidioc_vdec_s_fmt(struct file *file, void *priv,
 	if (!q_data)
 		return -EINVAL;
 
+	/* Stateless resolution changes require both queues to be stopped. */
+	if (dec_pdata->uses_stateless_api &&
+	    (vb2_is_streaming(v4l2_m2m_get_src_vq(ctx->m2m_ctx)) ||
+	     vb2_is_streaming(v4l2_m2m_get_dst_vq(ctx->m2m_ctx))))
+		return -EBUSY;
+
 	pix_mp = &f->fmt.pix_mp;
 	/*
 	 * Setting OUTPUT format after OUTPUT buffers are allocated is invalid
-	 * if using the stateful API.
+	 * for stateful decoders. Stateless decoders may change resolution with
+	 * the same codec only while the OUTPUT queue is stopped.
 	 */
-	if (!dec_pdata->uses_stateless_api &&
-	    f->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE &&
-	    vb2_is_busy(&ctx->m2m_ctx->out_q_ctx.q)) {
+	if (f->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE &&
+	    vb2_is_busy(&ctx->m2m_ctx->out_q_ctx.q) &&
+	    (!dec_pdata->uses_stateless_api ||
+	     pix_mp->pixelformat != q_data->fmt->fourcc)) {
 		mtk_v4l2_vdec_err(ctx, "out_q_ctx buffers already requested");
-		ret = -EBUSY;
+		return -EBUSY;
 	}
 
 	/*
-	 * Setting CAPTURE format after CAPTURE buffers are allocated is
-	 * invalid.
+	 * Stateless OUTPUT also updates CAPTURE geometry. Do not change either
+	 * format while CAPTURE buffers are allocated.
 	 */
-	if ((f->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE) &&
+	if ((f->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE ||
+	     dec_pdata->uses_stateless_api) &&
 	    vb2_is_busy(&ctx->m2m_ctx->cap_q_ctx.q)) {
 		mtk_v4l2_vdec_err(ctx, "cap_q_ctx buffers already requested");
-		ret = -EBUSY;
+		return -EBUSY;
 	}
 
 	fmt = mtk_vdec_find_format(f, dec_pdata);
