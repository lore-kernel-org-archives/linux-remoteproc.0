Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309442;
	b=rfpmVC/Il6fqyjP8um/nUbYJ4rMlyzA20A1guxlfk/XEeM41AJACNhzSlZcfJonuxK4j
	 aEKjKd6HUDUMOsAU13u0AmkAGOI4JOGNxRuEVO0/Sgzdgf7OYLmCdSKYkv5qgQSF1ASR4
	 EKrieYw6oOS7U/19daOEyab4JylcEV44Ap7Lt8rSYynyKUfbmi2fRMO4e6hgo5wDlmvKI
	 DI9ntSQmEjG/eKquZoH0n7Vl647gik4W3WFXtRDKvGIQymXmccuNOUqLF7jII/53vJdHM
	 YWZHkA2GlWc/yRM488IF5o3a8BAoj0YJ15Xx+dps7iYVpRZIU2LKSllPngdwXdY5nLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309442;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Ly0Qlc63v7mSXi+WMYTO+61MZTQBtUvHf0FzuonrFCs=;
	b=T24WUQ5CMuEWzFW4vVa59buM3GnXjlzcBt2bP7Xf7/T+nmKbU6qJuufnczm5csSEDbuG
	 wcKmCG+0WntdcEckc7KinS5oVbLzAXJKhWJ5A96jfu3lQ1ZwI8szAwetJsLMih5ri2MeI
	 key6XsQLQOqtF2j6gGigZf3ABus/KB38gsGWLWE+9XFT9KGMSiss2GRW+zFvJfmSNhA9p
	 hkgcTcepnK1CftLcMZMxH0dQJRGzDFik/m1PggWqRRjHSDH5JFM9LdiUGMOUSphkZR0Q0
	 LcvbKT8KKSKElq9sz/7b2mf1kZpHFKxQJvMOAQ8cnOWdBmDBM2ABsjK6rI21MtccIOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=vTOx+8R1;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7F09606A322;
	Thu,  3 Dec 2026 14:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F09606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=vTOx+8R1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=Ly0Qlc63v7mSXi+WMYTO+
	61MZTQBtUvHf0FzuonrFCs=; b=vTOx+8R1Yw623xV1gCX+/XhTG6nyOLlfKOkK9
	XUH+mzjmvSH8lynYIG/2EmFVlU2a5Xgt+Er7Cxed3nbzQ+T5TwG/82c5HJoVCRpN
	O3S5eKRjNeMqS3mraTI9mvMhoDHpIaauKiD8H47rXSIsIB9FjPhNfGnxDF8kJFhg
	ZjlIkE=
Received: from [127.0.1.1] (unknown [114.214.181.162])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgD3Wh+ugRFrfo4jAQ--.696S2;
	Thu, 03 Dec 2026 22:50:22 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH] remoteproc: qcom_q6v5_pas: Release DTB firmware after loading it
Date: Thu, 03 Dec 2026 22:50:22 +0800
Message-ID: <179630942234.3310566.12465022023187939621@mail.ustc.edu.cn>
In-Reply-To: <20261127064025.1948456-1-gopikrishna.garmidi@oss.qualcomm.com>
References: <20261127064025.1948456-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgD3Wh+ugRFrfo4jAQ--.696S2
X-Coremail-Antispam: 1UD129KBjvdXoWruFWkGFW8Xw4UuFWDKryDZFb_yoWxuFbEvr
	W7CrZ7u3WFq39Fqa47Jry2ga97WFZ8Zw47t3yFvw4ayry5Xan3ur1kCFWrX3s3GrWUArn8
	uFnIqrWUCrnIkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb28YjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCF04k2
	0xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jYbyZUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREKB2sQqiJ67AAXsv

Hi Gopikrishna,
We sent the same change on 2026-10-27 as "remoteproc: qcom_q6v5_pas:
release DTB firmware"
(<20261027132944.242550-1-xiaqinghuan@mail.ustc.edu.cn>).
Our version releases through a local variable and drops the
pas->dtb_firmware member, so the pointer cannot be used after the image is
in the carveout; yours keeps the member and sets it to NULL. Behaviour on
this path is the same.

I would prefer to keep the earlier one, since it removes the member rather
than leaving a NULL-valued one behind. If you think your form should win,
please say so and I will withdraw ours.
Regards, Qianhui
---
Prepared with AI assistance (pi coding agent); reviewed and edited by me.

