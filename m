Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351164;
	b=5mRWyAQUiQPWvJ+2qry6LllCtodukZ6eKjqn7QTzmOOql0UKb+w2/EbeVICieN2uK7sW
	 Xj+CX8TJs/pXU9XfGtmRqNWIMS3a/ZgM6A0lMTut57TwwheNpAHycNLdlC2NKrFihUXlC
	 BLHs4E20lnSnZxkJy0dPw7AX+b8SATlJxosS8sKygczyM2Xs0bipBBCbWr3VIPYhUlHVw
	 gF/JEqtLS3mo60CN5LhKY6UT4Ak99lszGDUF0IY5W/F/dcbE9PAXS3S1Wnx6g8NphOFxl
	 9TJj7SMy/s6ikhm3QaLIqmqLHj3AFi2QYG7j/o9OeMSTgTUGSWWJ/OaG/3vGoWNS5JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351164;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w6bcIumFXxRIBlAJsWLRbc54Z/HjW1siAaVX/lUaZTQ=;
	b=p0SGC3tuja/PZO7aBFhrZYNG6JkkneDUrX1o1G+C00TMTxu/ZeYA6YX7dTiuDIfyIYkl
	 vJio5yaeOHodSHhOKgKA/cmnNgBZ1ene6eUIf9DOGJqDX8hLGdnJrBMboMQ2SCmwZSltK
	 LrgDD4WBJXNjVwFzrI0Mx0avVYg/tPnHd0qcEA1ebuoEzNhMP290p8MDDE002zuaRlWgV
	 4/av3+vQyx76fMX2Uw4To5btsTMif24Qc3zO9KfVUZVxq0CQHVjIM/0V25EIb9oFDnX37
	 NCpI/B5QcHHuAWUj3Io2CiLg9m0m5eyaS39iJudFvwMzpgPFhDf1HTfHJbgKWpxnCvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GCPUnKQV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CHs3feXu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C9F606A31D
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 16:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C9F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GCPUnKQV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CHs3feXu
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFF6DYc175497
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 16:12:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w6bcIumFXxRIBlAJsWLRbc54Z/HjW1siAaVX/lUaZTQ=; b=GCPUnKQVXaDm/q0R
	DtvL7AiJcDgYd3PPePrfzscUggUBSStZRM9BZx6mbQJEWP5J1iaBPma/RD4qjYY8
	eB/qytICLHgS+J0o2E5CdeppChGJPIe6xWC9KGaY60WWlAYN359/ldkvltEY0877
	3wCfNGM8UC7C69xKvXw92h4qi09r+0/uSdmYiS/3OQBm1iyRpFUPAY0tgQQPmcIb
	8DMxdTuPqDOT4ei0rmP3IYbIRUebw/jpv73WhICenN3h8yn98+oGDg1qQKvhgC91
	NkqMeNfERPWl8BSSOnmI/TDsg9bVIT8qYxnf7K3pHv8GTZjRkIC5w1yUcHIEepzC
	lSvG+g==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8raj3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 16:12:42 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so55481e0c.2
        for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 08:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797351162; x=1797955962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w6bcIumFXxRIBlAJsWLRbc54Z/HjW1siAaVX/lUaZTQ=;
        b=CHs3feXu3yEM3tDPcdW6UEwXQudeq/lGNZFwoNR7Eg40TvL87pykbL9Tc0APSrTpRY
         A/LXtocMCZbU2PdBG6eWsAsPUepickzqHv4SK4BXdjiaTCKdZlMXJcHCzNyc2gIXqx5n
         mjFPqq+9UU85onUcu8cQiXBnYqM5otQ/L1cCpt9S3eeEz8fwOMs5lftYFjYpl9ROCdx8
         /3042/nxpcV6hwD5O7ouL+f7RK9HP9N/lxL0B0U13hhjohf73+SC3VLysTaDYPaJt7cm
         +LOuJTzhMYd+eHVla0mF5Am8xYyiiSQ5FzUEbXdmFzI4hHQwV8pSbrvZKP4frQ52vc1j
         A1Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351162; x=1797955962;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w6bcIumFXxRIBlAJsWLRbc54Z/HjW1siAaVX/lUaZTQ=;
        b=xv7oNgLWy+jk+1BKMZyon0u6mZz9cqp++tpwIXJCCSMqWAh6IXc9aebi0s30ZW++FD
         tvdFUK1qs68binkQ1Csfet7079hO809kPRRsPHYEg7qRd1Nage+lGGbU1l+Mq420Ki8U
         KwRJf0Nq/1WnXJkLkofSp5CUyC2M6h+toksC4uMAUGYw1n1iVl4ArKg/cDUqiTdZaMoH
         PuuLL5sz/WDZIEbFShzFhN0RXx9dERRWREyPdxQgZxJ4aQsgCw34ndLVOsT0uVXqdzlk
         qWrGOFWR+JQqlnVb1ajFPQwWOhbK4CqT1FvKzripA2D+rRKBK9x9npLX3OWGtMCJE6Xa
         6VHQ==
X-Gm-Message-State: AB4q+uH76PvUAVF50JdBCjR1pXPPMdr2qvO10Bh4yu5fGRUBqhlWXvCf
	I9GHw1Vk+sUZ6q1HweKPrZxYCE23HVQPmZbC2GvTVHc6bbk4wIEGzHyeuGoQo6vTfhvhXnHti8C
	8ljcTEjuy0KPA+GCxTJ68dR1s6rQTBD1gOKx5hZrrRvWsHK9+ezrzp4V/D2RhCwq/adbZF50K
X-Gm-Gg: AZFdTZcJo4oJCCF6Bh7w6fLKEe6JlU+e5H0gWTYV3CuuKcxT4wJa+jxCUdM4cFTmsua
	u8qDmnzH9nVBJTN+rttib7s8wTdGV5Y9m34m+BA3CqkExf26R0n72uSLnZi3CGwXAdbw05kw6Je
	q8dj9mV1H63eWDv1DS0sG5ffD3tz8kLz9vO7VdDWG/dX1hOVLEHHTgrQdTcY8OhqdPBtly1YAe7
	6wnGxZGujTOdv1iFHDAzaCSMocqReBdZKf6QmqyDZepgEI7Z8eqSm781r4qbLY7ueYxavcRrQ4J
	ta+zHcc2Kx/8+6ggR66Ap6p4+m4nYd1jbnGKgfr1rv5Db4UYDllwJp25Jj96Px1t1pxzU4QV3mC
	YxjkjCycfc9D437HH39FeZXeiay93eap1APoBIbxtVF65S+/mjUT6TGIrKFq2sIZnEYSdLL0=
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr80110e0c.5.1797351162035;
        Tue, 15 Dec 2026 08:12:42 -0800 (PST)
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr80041e0c.5.1797351161491;
        Tue, 15 Dec 2026 08:12:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565791edb3sm79780766b.87.2026.12.15.08.12.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:12:40 -0800 (PST)
Message-ID: <14d4e897-99ef-45fa-abce-43cfd9f18621@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:12:38 +0100
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] remoteproc: qcom: guard against toc_size underflow in
 qcom_minidump()
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261215155959.95913-1-hujt25@mail2.sysu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215155959.95913-1-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2166fa cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XE7e8kCW_PgF7xvh2ewA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: xI9gE08wjcuxxNlUupBdg6qU0Om3VPWT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfX0KoTWZCp19gI
 RnGL/7sKSit+NiZSloSblTUlE5OGGx6683kpac5cpf/uyCDVd5v6sZ89NS4OZ3liiJ2GKh/e1QN
 1km6icT8AoNkOjYT3dOSuGc88FUKMY4=
X-Proofpoint-ORIG-GUID: xI9gE08wjcuxxNlUupBdg6qU0Om3VPWT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfX1ff9g8d8D5D9
 IXunjeztcr4h2OxPQx2XA7GxhtvRyvIn26QEzBN+MkRZwO/ScSram/923GGYx+zGQe0ZzNYjYVA
 Lq9VC4PvWGz+E6v6lLtAeuvAOPGq8v9+FNg/4+1S6i8uEjc/OVfpsjXSGIs8vPEvQlLjl9Vb8ht
 9jpOATH+BRi+oWsGHjQfpLfNJtBTaUAgZZs4TXL3whjZc/VIVtyIKwN1gVH1kXpHRWZKw47ZOk7
 s9s4jnKgpMVXCd48ZYLmi6TSDThl/rvMxHe5MFpoCVT9u5QAy0TwxG3oiGKA9WI5+Ju9QSffa3Y
 elAMdwN3VFi7gbSXfA48wey0cPFerXpI0SYZKOD+FXugUbU9KZWwXnDZrTKmGJCfMfgtHkVbwtk
 lHZ81elojDs4nUKm7RPMq+mceucAY2bVvNcucbEoPOS1NFe0F6MPpO5w7VIsTInt+PVMG5xQ5P+
 tQgU60C/rPVfEi3YxUQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150064

On 12/15/26 4:59 PM, Juntao Hu wrote:
> In qcom_minidump(), toc->status is read and num_ss is computed from
> (toc_size - offsetof(struct minidump_global_toc, subsystems)) without
> verifying that toc_size is at least
> offsetof(struct minidump_global_toc, subsystems).
> 
> If the SMEM item returned by qcom_smem_get() is smaller than the TOC
> header, the unsigned size_t subtraction underflows to a huge value,
> bypassing the subsequent minidump_id >= num_ss check and causing an
> out-of-bounds read on toc->subsystems[minidump_id].
> 
> Reject SMEM items smaller than offsetof(struct minidump_global_toc,
> subsystems) before accessing toc->status or computing num_ss.
> 
> Fixes: 743cfae79d24 ("remoteproc: qcom: Fix minidump out-of-bounds access on subsystems array")
> Cc: stable@vger.kernel.org
> Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
