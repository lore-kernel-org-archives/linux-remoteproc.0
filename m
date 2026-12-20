Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760841;
	b=oJ+ug5vXsU5oHJFoXQCMqEyETsvIiQ9l8cBtZDxkZmFbWb67R6GI37tG1YbaM7u3x9xo
	 YvVL7BFTsxLFkGIeilJ7pfnETXLzE40QSKtdTtsAmSoh1sMbZ6u+D0ZZLk8XcrpnsEsAV
	 Sk/23EJAMSw84D5rTsbOepzqwPJNG7fpQCrUQBxbo1o1YcXNrTXwC/sbKSqFrNIU762pT
	 kDyeg7CyGjSVw1PXfykGCMqbYbC9QZKHili4lV+Rnp/9rI4HhakMuwtzz2n5nqhWN2dJP
	 oGaHESJS5esVCEGPRmO9IpyhbgO7JJGC/1pTpEFulWUzznJK0P5f/jbSuyg3QQQpuCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760841;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=CEsJHS/IfQ+6ab5F3nwC2jgbq8irrlHWAMACY7UP68w=;
	b=4AqT6UQwUOl6+pzlEzTmg8CG46M29+zWKUjNGuSg1jgoHbpD2XhhVPs73RPGleldV9Al
	 8HszK1lDNwTFA1dozZz5j1etpKtdB7SB0MfrjcLkRz5XXXvJZDm2QNqiNK3PyGIMlKrSA
	 WBY59/84gr8UYsJhMVyGRuS58su8PEvOndBPEY8TTQv4RzlfpM//qNkMas8ciNmN/JkHf
	 tMWMNnUYTDeTZz2hhWPSNTtHhBQQ8crKif/35BwVXJKZoX2eEl4hf+KaPoXp6BWzKCg85
	 nQg2oCW75gCjYDkFil47t9r82X27tpSZJFTze9gZsG6o9e6riAhzJuEltBJ+VP6dIxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=fail reason="signature verification failed" header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=fZutnrFX;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C7B606A31A;
	Sun, 20 Dec 2026 10:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17C7B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=fZutnrFX
X-UUID: 3352c450fc5c11f1a7aecdb2598be72c-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=GdTNxRv2x60gsw4JaJrC05UxhCpiH0k6sNsfwn9J/yg=;
	b=fZutnrFX64iEZxlTzGWc+juYrQ150HdeOSjNzLkL+sq/5oUZ02NaRpQsVifeQXytUtMJDNosjhrpgJ7B2SEuYaAN6N27vW8med4SGQ888vJ+yhdJyAXa6XIhg+NI+SlHXtQx6ZDmR99EMmPcuN4S/pPk2Q2v+OFzlT5sif97beY=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:ff859daf-b5a7-4e91-9a85-929636c69b24,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:f3152b22-bdbe-4947-90a2-b6d10ffcbddc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3352c450fc5c11f1a7aecdb2598be72c-20261220
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1592089331; Sun, 20 Dec 2026 18:00:35 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:34 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:32 +0800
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
Subject: [PATCH 01/34] media: mediatek: vcodec: match decoder formats to queue types
Date: Sun, 20 Dec 2026 17:59:55 +0800
Message-ID: <20261220100028.2627682-2-kyrie.wu@mediatek.com>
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

The decoder format table contains both compressed bitstream entries and
decoded frame entries. mtk_vdec_find_format() matches only the fourcc, so
a CAPTURE format request can select a bitstream entry and an OUTPUT
request can select a frame entry.

Match the queue type as well as the fourcc. Accept MTK_FMT_DEC entries
only for OUTPUT and MTK_FMT_FRAME entries only for CAPTURE. Return NULL
for a queue-type mismatch so the existing TRY_FMT and S_FMT fallback
paths select a format for the requested queue.

Fixes: 590577a4e525 ("[media] vcodec: mediatek: Add Mediatek V4L2 Video Decoder Driver")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
index 13d70acda88b..68a8dab1b050 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
@@ -26,7 +26,11 @@ mtk_vdec_find_format(struct v4l2_format *f,
 
 	for (k = 0; k < *dec_pdata->num_formats; k++) {
 		fmt = &dec_pdata->vdec_formats[k];
-		if (fmt->fourcc == f->fmt.pix_mp.pixelformat)
+		if (fmt->fourcc == f->fmt.pix_mp.pixelformat &&
+		    ((f->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE &&
+		      fmt->type == MTK_FMT_DEC) ||
+		     (f->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE &&
+		      fmt->type == MTK_FMT_FRAME)))
 			return fmt;
 	}
 
