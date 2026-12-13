Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8398606A31D
	for <qemu-trivial@archiver.kernel.org>; Sun, 13 Dec 2026 18:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RBE9BNl7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WCoCsH63
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-trivial-bounces@nongnu.org>)
	id 1xcnwi-0005Kz-TJ; Sun, 13 Dec 2026 13:05:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcnwa-0005D0-Os
 for qemu-trivial@nongnu.org; Sun, 13 Dec 2026 13:05:10 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcnwY-0000uT-JQ
 for qemu-trivial@nongnu.org; Sun, 13 Dec 2026 13:05:08 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BDE3d072221844
 for <qemu-trivial@nongnu.org>; Sun, 13 Dec 2026 18:05:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 rACGt8ACk3hMz4iAGOt00+tGAZtTgUf/o+CvNOF0pOY=; b=RBE9BNl7xqrF+ZbY
 RWpiwMYfpZ9q99GzAGBEYkai2KiOBHYmY48gOxl905xW1Ktv6LmGvJ04JfB5VN2J
 olAjRm4bROaieqFN4O1+Qeo5naPNchInO/9ynOUMV2nIo8aJhS9LzKcOo02rd3CO
 V/M4G+XPwbB0+MSh8tFtgOtgKVxNFVKBhdo1rpKiQf9OvntLZg77dyqNDKiNzIKs
 bPmnGAN2d1dss0hdTec+Q3eVwb4SY6dMyFvSiVjygB3ME41+MUf3ZVErT4ufMs3N
 gUJj0D3dB1RzVHKCLPknakYYUDB28YB5ItY33UCbS3vzcBpxUKxd27om5ariioJM
 vNhX8g==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrk7wk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-trivial@nongnu.org>; Sun, 13 Dec 2026 18:05:02 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7db196d1845so2402286137.3
 for <qemu-trivial@nongnu.org>; Sun, 13 Dec 2026 10:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797185102; x=1797789902; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=rACGt8ACk3hMz4iAGOt00+tGAZtTgUf/o+CvNOF0pOY=;
 b=WCoCsH63YFA8E2DxkpAMfJsZ4ot0mRkAJvEN6vs+0dnifE9u5ZgUBGRg/Cwvlnnp1F
 992pbVJKt8Lg1HB/wYpQTg4OiWmD7rRMY4rFn4hBePOJLCPVHjDYxAX2l1kKbVE9fu2p
 TrKI/pWBQDdsFtqRBR9eD+zioKvIp9XW08y/Sp6EVo4LnhB2ctpXKzMREN6beZn0302/
 MA2bUyktvs3e7qmfrTWa6BSK+mq1Pyj8YhuKlgWN0BXGupGpDrbPGmELAUlwIbX3la4B
 eupQF2QV78LICiJStfjoSnq9bDerEz2HpLDwB2qV4cxSEnp2b4/7fLHUhTc9OxFlALXO
 G5LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797185102; x=1797789902;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rACGt8ACk3hMz4iAGOt00+tGAZtTgUf/o+CvNOF0pOY=;
 b=Bd49bz7wxS5pUqWzBzpzkqHLCqHDUgx48nYcrIbdN03F4eekCUaWJ6hecX508g3sbQ
 mX90kZ4L4YerOlLEFnrD779BIoQHeb7WrbhagT122+NNMtX2tgkCBd2zikbJle9dp7EG
 UrXwLpowUGfVB5SmWtazncm6X2sRgfJMI68ESaUNJIHUfO80lEv1B1MirROSdlN3fEMQ
 opEVobJ2I0bMdNwVlHWaExWSPcOt0FabzUCmO2zmzdR74fv6l9oI4VxgiV7AbMv5YfoY
 DwwUkBL9oRdxCuuiqXDjuRCa5XhisCTx4EPm/qyqAj9ptaedJuV+ktfeyTGoS2jnScCl
 AVlg==
X-Forwarded-Encrypted: i=1;
 AL+hErHXqFZg5W6QHLKX0NtmeCP5TZk+VQ5ZFw/5GplJRwUjpKj1BnXQNNM2XnRKc15Y6vKAD+AH9xIiNgF+2CQ=@nongnu.org
X-Gm-Message-State: AB4q+uEideMGBhxa5s//QAOX2GGrJuXhY775oZPf2FW3qV4g3y9IoX8E
 FRdieM2xPNzjIu89m/CmbcWV0jWSKSZimkNhByr2g3GGn8wDFbBDKRo4nnChE69Zcf/ZxDJoy0h
 W8Q/CDN4k8YqepFQrggiuO625ZFp3dqQH0z2gB0go4FKigZa7OavCKI7GMBbm
X-Gm-Gg: AZFdTZeZCNr23ymfbSsvg+zCmI1b4RccaqPT4TVsTWt39I0tTnNsANVfi7UHjGlW2nc
 IOylpY9LUq4WCwjoJ9T20Prw5ygtUXQYizDLiQ9a3Svpwjfqo5hvqhFC3NPAs7lxVLkf0x6zlOv
 ijW0Rq/MZU6//0uAd1Zg/7NMa7zaf0Qhn0gURj8YdUPAex1mTte891v69O3lqLKDlhXSoDXxid+
 JxhEcaBF4YdYrmDtkuOQwiJzQUWeY01bnFsqk13rDNZwJxCYLBaKLL2wMC72k6h+fNMxObdAY1s
 N4qJPL0g3bGl9yZqVzLsIAnJ9z4zla0aEwYoPsAAOlm5WmckhHt2s8S0I6veFkTW5DRkVEY6n5J
 VN3SgGkao6TVanuNl5WRAOU6EbXnQHtmuQp1b0yPYzywDYyLocr5DtwW2OIRVKvXy+38OXcT+1v
 UErVhdUKYCC6OC9wI9Eg==
X-Received: by 2002:a05:6102:b02:b0:7db:1890:ba70 with SMTP id
 ada2fe7eead31-7db8e185273mr2531273137.9.1797185101658; 
 Sun, 13 Dec 2026 10:05:01 -0800 (PST)
X-Received: by 2002:a05:6102:b02:b0:7db:1890:ba70 with SMTP id
 ada2fe7eead31-7db8e185273mr2531267137.9.1797185101187; 
 Sun, 13 Dec 2026 10:05:01 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4c5fa8sm181542935e9.13.2026.12.13.10.04.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 10:05:00 -0800 (PST)
Message-ID: <9cd387b0-0719-4e4d-8e4f-84e5f0967c51@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 19:04:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] gdbstub: avoid reporting stale register values
To: Florian Albertz <git@rlnm.net>, qemu-devel@nongnu.org,
 Richard Henderson <richard.henderson@linaro.org>
Cc: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-trivial@nongnu.org
References: <20261213-fix-gdbstub-register-request-v1-1-65351dd71e95@rlnm.net>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261213-fix-gdbstub-register-request-v1-1-65351dd71e95@rlnm.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA3MCBTYWx0ZWRfX/UT5kH/fnF/3
 A6oonWYAMAEuK1tO0DmRPOwmeIaRM3uem2uYDuqn076bD3ya6SEbK7iNxwfw7PwctGp6Cd85qle
 fSOO6xMFAhyYvaNe5YH+dkXmNjbYEhZSS34BFmVhBbvMuhPAQGvyGHjtsen649kdSvnC96v8BuX
 vZ9mV7RqBXzuc8t8dWopf35lROHOJg5Umha361En4x/bhrPT9j/TmqorAw5i3JAPeGW4WMYBkCW
 TT3cGbsU+g9oVb6xVj0WuJItTNSMZ6aQj+DrmNENNUNF+FVyxrKyD3QX5sMvluriqLqU+0Z+jo5
 iAkoyxgF9FFkD1scl46ygGNjQ420I/GGB5LDVjDPrJKTQWwBeSEepJn8NMxc+pK0I340N5b3s9W
 bTtrBRFHzHmw+1JfHt16i7uhfFabV41gpnhPJ9nvIZmq5CGW/yO7Vk/oL9zzjcDdLQKGZfEFwMZ
 dkhoeuByYWFEskzzRaw==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1ede4e cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=p0WdMEafAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vn0uIduhAAAA:8
 a=pGLkceISAAAA:8 a=5E6FCWpz8KJiezboWt0A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=p9KQk5zEyKAniJv7wgcL:22
X-Proofpoint-GUID: uSWrk0Q48p3wMGJGWoqEe7I2RtBl4zb7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA3MCBTYWx0ZWRfXx/5CZVO0Eumq
 VG+sYgYyAS44z73GGBJpt7uLugqTt9L97F60J+9Jio5hPUwCHpyLDKYA+qwuMKsY9QbAfWPJwO4
 2O+a7fGy7kmMc7gfpfcErVw5QVw1k9U=
X-Proofpoint-ORIG-GUID: uSWrk0Q48p3wMGJGWoqEe7I2RtBl4zb7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130070
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-trivial@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-trivial.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-trivial>
List-Post: <mailto:qemu-trivial@nongnu.org>
List-Help: <mailto:qemu-trivial-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-trivial>,
 <mailto:qemu-trivial-request@nongnu.org?subject=subscribe>
Sender: qemu-trivial-bounces+qemu-trivial=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian,

On 13/12/26 12:22, Florian Albertz wrote:
> 
> 
> ---
> When connecting to qemu using the gdb stub, the lldb debugger uses `p`
> messages to retrieve single register values. This is in contrast to
> gdb, which always uses `g` messages to retrieve all registers at once.
> 
> Due to a missing `cpu_synchronize_state` call, qemus handler for `p`
> messages currently reports stale values, resulting in broken lldb
> behavior.
> 
> Some additional information (including packet logs of comparable gdb
> and llvm sessions) can be found in the linked gitlab work item.
> 
> I failed to add a test because as far as I can tell, gdb only sends
> `p` messages as a fallback and I found no easy way to provoke it to
> send one inside a test.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5157
> Signed-off-by: Florian Albertz <git@rlnm.net>
> ---
>   gdbstub/gdbstub.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/gdbstub/gdbstub.c b/gdbstub/gdbstub.c
> index 38fe56a5d3..b5b4984948 100644
> --- a/gdbstub/gdbstub.c
> +++ b/gdbstub/gdbstub.c
> @@ -1247,6 +1247,7 @@ static void handle_get_reg(GArray *params, void *user_ctx)
>           return;
>       }
>   
> +    cpu_synchronize_state(gdbserver_state.g_cpu);

Indeed. Someone also sent a patch for it and we were waiting for
a reorg from Richard.
https://lore.kernel.org/qemu-devel/2a5309b5-41af-4166-ba03-67bccfcdea18@oss.qualcomm.com/

Richard, should we proceed merging 
20260920023640.1861-1-bodenrandin1@gmail.com?
That would be a 1-line change for you when rebasing your work.

>       reg_size = gdb_read_register(gdbserver_state.g_cpu,
>                                    gdbserver_state.mem_buf,
>                                    gdb_get_cmd_param(params, 0)->val_ull);
> @@ -2521,4 +2522,3 @@ void gdb_create_default_process(GDBState *s)
>       process->attached = false;
>       process->target_xml = NULL;
>   }
> -
> 
> ---
> base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
> change-id: 20261213-fix-gdbstub-register-request-515595ce7eb5
> 
> Best regards,
> --
> Florian Albertz <git@rlnm.net>
> 
> 


